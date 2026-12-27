#!/usr/bin/env python3
"""Remove a China continental (CHN) dos territórios do app."""
import os, sys, time, jwt, requests
APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
BASE = "https://api.appstoreconnect.apple.com"


def H():
    now = int(time.time())
    tok = jwt.encode({"iss": os.environ["APPLE_API_ISSUER_ID"], "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"},
                     os.environ["APPLE_API_KEY_P8"], algorithm="ES256",
                     headers={"kid": os.environ["APPLE_API_KEY_ID"], "typ": "JWT"})
    return {"Authorization": f"Bearer {tok}"}


aid = requests.get(f"{BASE}/v1/apps/{APP_ID}/appAvailabilityV2", headers=H(), timeout=30).json()["data"]["id"]
url, params, target = f"{BASE}/v2/appAvailabilities/{aid}/territoryAvailabilities", {"limit": 200, "include": "territory"}, None
while url and not target:
    j = requests.get(url, headers=H(), params=params, timeout=30).json()
    for t in j["data"]:
        if t["relationships"]["territory"]["data"]["id"] == "CHN":
            target = t
    url, params = j.get("links", {}).get("next"), None
if not target:
    sys.exit("CHN não encontrada")
print("CHN antes:", target["attributes"])
r = requests.patch(f"{BASE}/v1/territoryAvailabilities/{target['id']}", headers={**H(), "Content-Type": "application/json"},
                   json={"data": {"type": "territoryAvailabilities", "id": target["id"], "attributes": {"available": False}}}, timeout=30)
if r.status_code >= 300:
    sys.exit(f"PATCH falhou: HTTP {r.status_code} {r.text[:800]}")
print("OK    CHN removida:", r.json()["data"]["attributes"])
