import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("steadfetch/ocean-container-tracking-monitor").call(
    run_input={
        "refs": ["DRYU9684015", "6468636830"],
        "carrier": "auto",
    }
)

for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item)
