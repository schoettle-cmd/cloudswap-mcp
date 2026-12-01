#!/bin/sh
# Quote a 16 vCPU, 32 GB, 2 hour job in Europe. Quotes need no key.
curl -s https://cloudswap.ai/api/quote \
  -H 'content-type: application/json' \
  -d '{"vcpus":16,"mem_gb":32,"hours":2,"regions":["eu"],"spot_ok":true}' \
  | jq '.choice | {provider, region, price_hr, job_cost_usd}'
