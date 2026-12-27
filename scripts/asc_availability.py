#!/usr/bin/env python3
"""Somente leitura: mostra se a China continental está nos territórios do app."""
import os, sys, time, jwt, requests
APP_ID = os.environ.get("ASC_APP_ID", "6813728967")
BASE = "https://api.appstoreconnect.apple.com"
now = int(time.time())
tok = jwt.encode({"iss": os.environ["APPLE_API_ISSUER_ID"], "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"},
                 os.environ["APPLE_API_KEY_P8"], algorithm="ES256",
                 headers={"kid": os.environ["APPLE_API_KEY_ID"], "typ": "JWT"})
H = {"Authorization": f"Bearer {tok}"}
r = requests.get(f"{BASE}/v1/apps/{APP_ID}/appAvailabilityV2", headers=H, timeout=30)
print("appAvailabilityV2:", r.status_code, r.text[:300] if r.status_code != 200 else "ok")
if r.status_code == 200:
    aid = r.json()["data"]["id"]
    d = r.json()["data"]["attributes"]
    print("atributos:", d)
    url = f"{BASE}/v2/appAvailabilities/{aid}/territoryAvailabilities"
    rows, params = [], {"limit": 200, "include": "territory"}
    while url:
        rr = requests.get(url, headers=H, params=params, timeout=30)
        if rr.status_code != 200:
            print("territoryAvailabilities:", rr.status_code, rr.text[:300]); break
        j = rr.json()
        for t in j["data"]:
            tid = t["relationships"]["territory"]["data"]["id"]
            rows.append((tid, t["attributes"].get("available"), t["attributes"].get("releaseDate")))
        url, params = j.get("links", {}).get("next"), None
    print("territórios:", len(rows), "disponíveis:", sum(1 for x in rows if x[1]))
    print("CHN:", [x for x in rows if x[0] == "CHN"])
