import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("steadfetch/youtube-comments-scraper").call(
    run_input={
        "startUrls": [{"url": "https://www.youtube.com/watch?v=kJQP7kiw5Fk"}, {"url": "https://www.youtube.com/watch?v=9bZkp7q19f0"}],
        "sortCommentsBy": "NEWEST_FIRST",
        "maxComments": 100,
    }
)

for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item)
