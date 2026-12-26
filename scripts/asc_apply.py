#!/usr/bin/env python3
"""Aplica no App Store Connect os metadados de store-kit/APP_STORE.md.

Atualiza nome, subtítulo, política de privacidade, textos da versão, notas de
revisão, capturas, classificação etária e seleciona o build. NUNCA envia para revisão.
"""
import hashlib
import os
import re
import sys
import time
from pathlib import Path

import jwt
import requests

APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
BUILD_NUMBER = os.environ.get("ASC_BUILD", "3")
BASE = "https://api.appstoreconnect.apple.com"
ROOT = Path(__file__).resolve().parent.parent
PRIVACY_URL = "https://socialbot114-cell.github.io/swing-brasilia-ios/"
failures = []


def token() -> str:
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["APPLE_API_ISSUER_ID"], "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"},
        os.environ["APPLE_API_KEY_P8"], algorithm="ES256",
        headers={"kid": os.environ["APPLE_API_KEY_ID"], "typ": "JWT"})


def call(method, path, body=None, **params):
    r = requests.request(method, BASE + path, headers={"Authorization": f"Bearer {token()}"},
                         json=body, params=params, timeout=60)
    if r.status_code >= 300:
        raise RuntimeError(f"{method} {path}: HTTP {r.status_code} {r.text[:500]}")
    return r.json() if r.text else {}


def step(name):
    def deco(fn):
        try:
            fn()
            print(f"OK    {name}")
        except Exception as e:  # noqa: BLE001
            failures.append(name)
            print(f"FALHA {name}: {e}")
    return deco


md = (ROOT / "store-kit" / "APP_STORE.md").read_text(encoding="utf-8")


def section(title):
    return re.search(r"## " + re.escape(title) + r"\n\n(.*?)(?=\n## )", md, re.S).group(1).strip()


def bullet(label):
    return re.search(r"- " + re.escape(label) + r": `(.*?)`", md).group(1)


NAME, SUBTITLE = bullet("Nome"), bullet("Subtítulo")
assert len(NAME) <= 30 and len(SUBTITLE) <= 30
PROMO, DESC, KEYWORDS, NOTES = (section("Texto promocional"), section("Descrição"),
                                section("Palavras-chave"), section("Notas de revisão"))
assert len(PROMO) <= 170 and len(DESC) <= 4000 and len(KEYWORDS) <= 100

app_info = call("GET", f"/v1/apps/{APP_ID}/appInfos")["data"][0]["id"]
version = call("GET", f"/v1/apps/{APP_ID}/appStoreVersions")["data"][0]["id"]
print(f"Versão alvo: {version}")


@step("Nome, subtítulo e URL de privacidade")
def _():
    loc = call("GET", f"/v1/appInfos/{app_info}/appInfoLocalizations")["data"][0]["id"]
    call("PATCH", f"/v1/appInfoLocalizations/{loc}", {"data": {"type": "appInfoLocalizations", "id": loc, "attributes": {
        "name": NAME, "subtitle": SUBTITLE, "privacyPolicyUrl": PRIVACY_URL}}})


vloc = call("GET", f"/v1/appStoreVersions/{version}/appStoreVersionLocalizations")["data"][0]["id"]


@step("Descrição, palavras-chave e texto promocional")
def _():
    call("PATCH", f"/v1/appStoreVersionLocalizations/{vloc}", {"data": {
        "type": "appStoreVersionLocalizations", "id": vloc, "attributes": {
            "description": DESC, "keywords": KEYWORDS, "promotionalText": PROMO}}})


@step("Notas de revisão")
def _():
    rd = call("GET", f"/v1/appStoreVersions/{version}/appStoreReviewDetail")["data"]["id"]
    call("PATCH", f"/v1/appStoreReviewDetails/{rd}", {"data": {
        "type": "appStoreReviewDetails", "id": rd, "attributes": {"notes": NOTES}}})


@step("Classificação etária 18+ (override)")
def _():
    call("PATCH", f"/v1/ageRatingDeclarations/{app_info}", {"data": {
        "type": "ageRatingDeclarations", "id": app_info, "attributes": {
            "matureOrSuggestiveThemes": "FREQUENT_OR_INTENSE", "ageRatingOverrideV2": "EIGHTEEN_PLUS",
            "socialMedia": False, "sharedLocation": False, "datingAndRelationships": False,
            "socialMediaAgeRestricted": False}}})


@step("Build selecionado")
def _():
    builds = call("GET", "/v1/builds", **{"filter[app]": APP_ID, "filter[version]": BUILD_NUMBER})["data"]
    assert builds and builds[0]["attributes"]["processingState"] == "VALID", "build não encontrado ou não VALID"
    call("PATCH", f"/v1/appStoreVersions/{version}/relationships/build",
         {"data": {"type": "builds", "id": builds[0]["id"]}})


@step("Capturas de tela (substitui as antigas)")
def _():
    sets = call("GET", f"/v1/appStoreVersionLocalizations/{vloc}/appScreenshotSets")["data"]
    sset = next((s["id"] for s in sets if s["attributes"]["screenshotDisplayType"] == "APP_IPHONE_65"), None)
    if not sset:
        sset = call("POST", "/v1/appScreenshotSets", {"data": {
            "type": "appScreenshotSets", "attributes": {"screenshotDisplayType": "APP_IPHONE_65"},
            "relationships": {"appStoreVersionLocalization": {"data": {"type": "appStoreVersionLocalizations", "id": vloc}}}}})["data"]["id"]
    for old in call("GET", f"/v1/appScreenshotSets/{sset}/appScreenshots")["data"]:
        call("DELETE", f"/v1/appScreenshots/{old['id']}")
    for f in sorted((ROOT / "store-kit" / "screenshots" / "iphone").glob("*.png")):
        data = f.read_bytes()
        shot = call("POST", "/v1/appScreenshots", {"data": {
            "type": "appScreenshots", "attributes": {"fileName": f.name, "fileSize": len(data)},
            "relationships": {"appScreenshotSet": {"data": {"type": "appScreenshotSets", "id": sset}}}}})["data"]
        for op in shot["attributes"]["uploadOperations"]:
            chunk = data[op["offset"]: op["offset"] + op["length"]]
            r = requests.put(op["url"], data=chunk, headers={h["name"]: h["value"] for h in op["requestHeaders"]}, timeout=120)
            r.raise_for_status()
        call("PATCH", f"/v1/appScreenshots/{shot['id']}", {"data": {
            "type": "appScreenshots", "id": shot["id"],
            "attributes": {"uploaded": True, "sourceFileChecksum": hashlib.md5(data).hexdigest()}}})
        print(f"      enviada {f.name}")


print("\nCopyright NÃO alterado (confirmar o titular). Nada foi enviado para revisão.")
sys.exit(1 if failures else 0)
