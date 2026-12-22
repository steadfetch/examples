import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("steadfetch/google-autocomplete-scraper").call(
    run_input={
        "keywords": ["solar panels"],
        "language": "en",
        "country": "us",
        "expansionPatterns": ["questionPrefixes"],
        "maxDepth": 1,
        "maxQueries": 50,
    }
)

for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item)
