#!/usr/bin/env python3
"""Define o copyright e envia a versão para a App Review.

Só deve ser executado depois de confirmação explícita do titular do app.
"""
import os
import sys
import time

import jwt
import requests

APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
COPYRIGHT = os.environ.get("ASC_COPYRIGHT", "2026 Richard Dantas")
BASE = "https://api.appstoreconnect.apple.com"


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
        sys.exit(f"{method} {path}: HTTP {r.status_code}\n{r.text[:1500]}")
    return r.json() if r.text else {}


ver = call("GET", f"/v1/apps/{APP_ID}/appStoreVersions")["data"][0]
vid, state = ver["id"], ver["attributes"]["appStoreState"]
print(f"Versão {ver['attributes']['versionString']}: {state}")
if state not in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED"):
    sys.exit(f"Estado inesperado ({state}); nada foi enviado.")
build = call("GET", f"/v1/appStoreVersions/{vid}/build")["data"]
assert build and build["attributes"]["version"] == "3", "build 3 não está selecionado"

call("PATCH", f"/v1/appStoreVersions/{vid}", {"data": {
    "type": "appStoreVersions", "id": vid, "attributes": {"copyright": COPYRIGHT}}})
print(f"OK    copyright = {COPYRIGHT}")

subs = call("GET", f"/v1/apps/{APP_ID}/reviewSubmissions", **{"filter[platform]": "IOS"})["data"]
open_sub = next((s for s in subs if s["attributes"]["state"] in ("READY_FOR_REVIEW", "UNRESOLVED_ISSUES")), None)
if open_sub:
    sid = open_sub["id"]
    print(f"Reutilizando submissão existente ({open_sub['attributes']['state']})")
else:
    sid = call("POST", "/v1/reviewSubmissions", {"data": {
        "type": "reviewSubmissions", "attributes": {"platform": "IOS"},
        "relationships": {"app": {"data": {"type": "apps", "id": APP_ID}}}}})["data"]["id"]
    print("OK    submissão criada")

items = call("GET", f"/v1/reviewSubmissions/{sid}/items")["data"]
for it in items:
    a = it["attributes"]
    print(f"      item: state={a.get('state')} resolved={a.get('resolved')} removed={a.get('removed')}")
    if open_sub and a.get("state") == "REJECTED" and not a.get("resolved"):
        call("PATCH", f"/v1/reviewSubmissionItems/{it['id']}", {"data": {
            "type": "reviewSubmissionItems", "id": it["id"], "attributes": {"resolved": True}}})
        print("OK    item marcado como resolvido")
if not items:
    call("POST", "/v1/reviewSubmissionItems", {"data": {
        "type": "reviewSubmissionItems",
        "relationships": {
            "reviewSubmission": {"data": {"type": "reviewSubmissions", "id": sid}},
            "appStoreVersion": {"data": {"type": "appStoreVersions", "id": vid}}}}})
    print("OK    versão adicionada à submissão")

res = call("PATCH", f"/v1/reviewSubmissions/{sid}", {"data": {
    "type": "reviewSubmissions", "id": sid, "attributes": {"submitted": True}}})
print(f"ENVIADA: estado da submissão = {res['data']['attributes']['state']}")
