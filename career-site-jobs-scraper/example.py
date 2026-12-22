import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("steadfetch/career-site-jobs-scraper").call(
    run_input={
        "careerSites": ["https://boards.greenhouse.io/stripe", "https://boards.greenhouse.io/anthropic"],
        "locations": ["London"],
        "maxItems": 50,
        "maxItemsPerSite": 25,
        "includeDescription": False,
    }
)

for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item)
