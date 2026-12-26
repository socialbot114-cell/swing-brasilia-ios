#!/usr/bin/env python3
"""Inspeção somente leitura do estado editável do app no App Store Connect."""
import json
import os
import sys
import time

import jwt
import requests

APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
BASE = "https://api.appstoreconnect.apple.com"


def token() -> str:
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["APPLE_API_ISSUER_ID"], "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"},
        os.environ["APPLE_API_KEY_P8"], algorithm="ES256",
        headers={"kid": os.environ["APPLE_API_KEY_ID"], "typ": "JWT"})


def get(path, **params):
    r = requests.get(BASE + path, headers={"Authorization": f"Bearer {token()}"}, params=params, timeout=30)
    if r.status_code != 200:
        print(f"!! {path}: HTTP {r.status_code} {r.text[:400]}")
        return None
    return r.json()


def show(title, data):
    print(f"\n== {title}")
    print(json.dumps(data, ensure_ascii=False, indent=1)[:3500])


infos = get(f"/v1/apps/{APP_ID}/appInfos")
show("appInfos", [{"id": i["id"], **i["attributes"]} for i in infos["data"]])
for i in infos["data"]:
    loc = get(f"/v1/appInfos/{i['id']}/appInfoLocalizations")
    show(f"appInfoLocalizations {i['id']}", [{"id": l["id"], **l["attributes"]} for l in loc["data"]])
    age = get(f"/v1/appInfos/{i['id']}/ageRatingDeclaration")
    if age:
        show(f"ageRatingDeclaration {i['id']}", age["data"])
    cats = get(f"/v1/appInfos/{i['id']}/relationships/primaryCategory")
    show("primaryCategory", cats and cats["data"])

vers = get(f"/v1/apps/{APP_ID}/appStoreVersions")
show("versions", [{"id": v["id"], **v["attributes"]} for v in vers["data"]])
for v in vers["data"]:
    vid = v["id"]
    locs = get(f"/v1/appStoreVersions/{vid}/appStoreVersionLocalizations")
    for l in locs["data"]:
        a = l["attributes"]
        show(f"versionLocalization {l['id']}", {k: (x if k in ("locale", "marketingUrl", "supportUrl") else (x or "")[:80]) for k, x in a.items()})
        sets = get(f"/v1/appStoreVersionLocalizations/{l['id']}/appScreenshotSets")
        for s in (sets or {"data": []})["data"]:
            shots = get(f"/v1/appScreenshotSets/{s['id']}/appScreenshots")
            show(f"screenshotSet {s['attributes']['screenshotDisplayType']} ({s['id']})",
                 [{"id": x["id"], "file": x["attributes"]["fileName"], "state": x["attributes"]["assetDeliveryState"]["state"]} for x in shots["data"]])
    rd = get(f"/v1/appStoreVersions/{vid}/appStoreReviewDetail")
    show("reviewDetail (sem dados de contato)", rd and {"id": rd["data"]["id"], "notes": (rd["data"]["attributes"].get("notes") or "")[:80]})
    b = get(f"/v1/appStoreVersions/{vid}/build")
    show("selected build", b and b["data"] and b["data"]["attributes"].get("version"))
