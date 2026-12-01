import json
import urllib.request

spec = {"vcpus": 16, "mem_gb": 32, "hours": 2, "regions": ["eu"], "spot_ok": True}
req = urllib.request.Request(
    "https://cloudswap.ai/api/quote",
    data=json.dumps(spec).encode(),
    headers={"content-type": "application/json"},
)
with urllib.request.urlopen(req) as r:
    q = json.load(r)

c = q["choice"]
print(c["provider"], c["region"], c["price_hr"], c["job_cost_usd"])
