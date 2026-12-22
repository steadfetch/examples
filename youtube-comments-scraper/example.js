import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const run = await client.actor('steadfetch/youtube-comments-scraper').call({
  startUrls: [{ url: 'https://www.youtube.com/watch?v=kJQP7kiw5Fk' }, { url: 'https://www.youtube.com/watch?v=9bZkp7q19f0' }],
  sortCommentsBy: 'NEWEST_FIRST',
  maxComments: 100,
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(JSON.stringify(items, null, 2));
