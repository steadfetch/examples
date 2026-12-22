# Google Autocomplete Suggestions Scraper — Make (step by step)

Run [`steadfetch/google-autocomplete-scraper`](https://apify.com/steadfetch/google-autocomplete-scraper) from a Make scenario and
land every result in a Google Sheet.

**Use case:** collect the questions people type in Google about your topic into Google Sheets, as ideas for articles, FAQ pages and ads.

> **Why steps instead of a `make-scenario.json`:** Make only exports a scenario *blueprint* from
> inside a Make account, so we would be shipping a file nobody here has imported. The four steps
> below build the same scenario in about three minutes; once you have it working you can export your
> own blueprint from Make and share it.

## Steps

1. In Make, create a new scenario and add **Schedule** (e.g. daily at 07:00).
2. Add **HTTP → Make a request**: `POST https://api.apify.com/v2/acts/steadfetch~google-autocomplete-scraper/run-sync-get-dataset-items`, body type `Raw` / JSON, header `Authorization: Bearer <your Apify token>` (paste your own token here; it stays in your Make scenario), body = the input JSON from the README. Enable *Parse response*.
3. Add **Google Sheets → Add a Row**, pick your spreadsheet and sheet, and map the fields you want from step 2 (each result is one row).
4. Run once with **Run once** to verify the mapping, then activate the scenario.

The Apify token is a credential **you** paste into your own Make scenario; no token is stored in this repository.

## Input (paste as the HTTP body)

```json
{
  "keywords": [
    "solar panels"
  ],
  "language": "en",
  "country": "us",
  "expansionPatterns": [
    "questionPrefixes"
  ],
  "maxDepth": 1,
  "maxQueries": 50
}
```

`keywords` is the list of topics; `expansionPatterns` adds question words or numbers; `maxQueries` caps the Google queries, one billed row each.

## Notes

- `run-sync-get-dataset-items` returns when the run finishes (up to 300 seconds); set the HTTP module
  timeout accordingly.
- Each run appends a fresh batch of rows. To avoid repeats, add a **Router + filter** on `query`
  before the Google Sheets module.
- Pricing: $0.50 per 1,000 Google queries, plus $0.00005 per run start (source: the Actor's Store listing).
- Full input and output reference: the [Store listing](https://apify.com/steadfetch/google-autocomplete-scraper).

Built by [Steadfetch](https://apify.com/steadfetch) — *web data that doesn't break*.
