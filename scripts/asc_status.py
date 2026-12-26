#!/usr/bin/env python3
"""Consulta somente leitura do App Store Connect: builds e versões do app.

Usa as variáveis APPLE_API_KEY_P8, APPLE_API_KEY_ID e APPLE_API_ISSUER_ID.
Não altera nada e nunca envia para revisão.
"""
import os
import sys
import time

import jwt
import requests

APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
BASE = "https://api.appstoreconnect.apple.com/v1"


def token() -> str:
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["APPLE_API_ISSUER_ID"], "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"},
        os.environ["APPLE_API_KEY_P8"],
        algorithm="ES256",
        headers={"kid": os.environ["APPLE_API_KEY_ID"], "typ": "JWT"},
    )


def get(path: str, **params):
    r = requests.get(f"{BASE}{path}", headers={"Authorization": f"Bearer {token()}"}, params=params, timeout=30)
    if r.status_code != 200:
        sys.exit(f"{path}: HTTP {r.status_code} {r.text[:300]}")
    return r.json()


def main() -> None:
    app = get(f"/apps/{APP_ID}")["data"]["attributes"]
    print(f"App: {app.get('name')} ({app.get('bundleId')})")

    print("\nBuilds (mais recentes primeiro):")
    builds = get("/builds", **{"filter[app]": APP_ID, "sort": "-uploadedDate", "limit": 5})["data"]
    for b in builds:
        a = b["attributes"]
        print(f"  build {a['version']}: {a['processingState']} · enviado {a['uploadedDate']} · expirado={a['expired']}")

    print("\nVersões:")
    versions = get(f"/apps/{APP_ID}/appStoreVersions", limit=5)["data"]
    for v in versions:
        a = v["attributes"]
        print(f"  {a['versionString']} ({a['platform']}): {a['appStoreState']}")


if __name__ == "__main__":
    main()
