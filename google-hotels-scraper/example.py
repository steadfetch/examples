import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("steadfetch/google-hotels-scraper").call(
    run_input={
        "city": "Barcelona",
        "maxResults": 40,
        "currency": "EUR",
        "language": "en",
        "country": "es",
    }
)

for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item)
