<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=agriaffaires-scraper"><img src="images/banner.png" alt="Agriaffaires Scraper API by Piloterr – scrape Agriaffaires data as JSON" width="100%"></a>
</p>

# Agriaffaires Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Agriaffaires Scraper API** lets you extract public data from Agriaffaires as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Agriaffaires Ad API** — Read one Agriaffaires machinery ad from its URL: price, make, model, year, hours, power, condition, seller, location, photos.
- **Agriaffaires Search API** — Search used farm machinery on Agriaffaires by keyword or listing URL: price, year, hours, power, seller, location and the next page.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Agriaffaires Ad API](#agriaffaires-ad-api) | `/v2/agriaffaires/ad` | 100 | Read one Agriaffaires machinery ad from its URL |
| [Agriaffaires Search API](#agriaffaires-search-api) | `/v2/agriaffaires/search` | 100 | Search used farm machinery on Agriaffaires by keyword or listing URL |

## Table of contents

- [How it works](#how-it-works)
- [Agriaffaires Ad API](#agriaffaires-ad-api)
- [Agriaffaires Search API](#agriaffaires-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Agriaffaires Ad API

Read one Agriaffaires machinery ad from its URL: price, make, model, year, hours, power, condition, seller, location, photos.

`GET | POST https://api.piloterr.com/v2/agriaffaires/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one Agriaffaires ad, usually the url of a search result. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/agriaffaires/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AgriaffairesAd = {
  id?: string;
  url?: string;
  make?: string;
  name?: string;
  year?: number;
  hours?: number;
  image?: string;
  model?: string;
  price?: number;
  images?: string[];
  seller?: string;
  category?: string;
  currency?: string;
  location?: string;
  power_hp?: number;
  condition?: string;
  reference?: string;
  description?: string;
  transmission?: string;
  hours_display?: string;
  power_display?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html",
});

const response = await fetch(`https://api.piloterr.com/v2/agriaffaires/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AgriaffairesAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/agriaffaires/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "47241155",
  "url": "https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html",
  "make": "New Holland",
  "name": "New Holland T7.245 AUTOCOMMAND",
  "year": 2022,
  "hours": 1150,
  "image": "https://d1grzqaobpv15j.cloudfront.net/pa/0-0/78682/47241155/47241155_1796713708_380.jpg",
  "model": "T7.245 AUTOCOMMAND",
  "price": 119000,
  "images": [
    "https://d1grzqaobpv15j.cloudfront.net/pa/0-0/78682/47241155/47241155_1796713708_380.jpg"
  ],
  "seller": "example",
  "category": "Tracteur agricole",
  "currency": "EUR",
  "location": "France, Pays de la Loire (Vendée)",
  "power_hp": 200,
  "condition": "Occasion - très bon état",
  "reference": "5699",
  "description": "tracteur etat neuf autoguidage complet pneus michelin frein echappement disponible",
  "transmission": "variation continue",
  "hours_display": "1 150 h",
  "power_display": "200 ch",
  "price_display": "119 000 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number, taken from the URL. |
| `url` | string | URL of the ad. |
| `make` | string | Manufacturer, or null. |
| `name` | string | Title of the ad. |
| `year` | integer | Year of the machine, or null. |
| `hours` | integer | Hours of use, or null. |
| `image` | string | First photo URL, or null. |
| `model` | string | Model, or null. |
| `price` | integer | Asking price, or null. |
| `images` | string[] | Photo URLs of the ad. |
| `seller` | string | Name of the seller or dealer, or null. |
| `category` | string | Machine category, or null. |
| `currency` | string | Currency code of the price, or null. |
| `location` | string | Country and region of the machine, or null. |
| `power_hp` | integer | Power in horsepower, or null. |
| `condition` | string | Condition given by the seller, or null. |
| `reference` | string | Seller reference, or null. |
| `description` | string | Text of the ad, or null. |
| `transmission` | string | Gearbox type, or null. |
| `hours_display` | string | Hours as written on the page, or null. |
| `power_display` | string | Power as written on the page, or null. |
| `price_display` | string | Price as written on the page, or null. |

## Agriaffaires Search API

Search used farm machinery on Agriaffaires by keyword or listing URL: price, year, hours, power, seller, location and the next page.

`GET | POST https://api.piloterr.com/v2/agriaffaires/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, such as a machine type, or an Agriaffaires listing URL. The page number is the number in the URL path. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/agriaffaires/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "tracteur",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AgriaffairesSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    hours?: number;
    image?: string;
    price?: number;
    seller?: string;
    category?: string;
    currency?: string;
    location?: string;
    power_hp?: number;
    hours_display?: string;
    power_display?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "tracteur",
});

const response = await fetch(`https://api.piloterr.com/v2/agriaffaires/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AgriaffairesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/agriaffaires/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "tracteur"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "47241155",
      "url": "https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html",
      "name": "New Holland T7.245 AUTOCOMMAND",
      "year": 2022,
      "hours": 1150,
      "image": "https://d1grzqaobpv15j.cloudfront.net/none/220-160/78682/47241155/47241155_1796713708_380.jpg",
      "price": 119000,
      "seller": "example",
      "category": "Tracteur agricole",
      "currency": "EUR",
      "location": "France, Pays de la Loire (Vendée)",
      "power_hp": 200,
      "hours_display": "1 150 h",
      "power_display": "200 ch",
      "price_display": "119 000 €"
    }
  ],
  "pagination": {
    "next": "https://www.agriaffaires.com/occasion/2/tracteur.html",
    "page": 1,
    "per_page": 52,
    "total_pages": 200,
    "total_results": 30833
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads on the page: id, name, url, price, price_display, currency, year, hours, hours_display, power_hp, power_display, category, location, seller and image. A fie |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].hours` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].seller` | string |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].power_hp` | integer |  |
| `results[].hours_display` | string |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (ads returned on this page), total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Agriaffaires plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Agriaffaires?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/agriaffaires/ad` **100**, `/v2/agriaffaires/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper) for plans.

### What data does the Agriaffaires API return?

Each endpoint returns structured JSON: **Agriaffaires Ad** — `id`, `url`, `make`, `name`, `year`, `hours`; **Agriaffaires Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].hours`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [Artsper Scraper API](https://github.com/piloterr/artsper-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=agriaffaires-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=agriaffaires-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=agriaffaires-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Agriaffaires is a trademark of its respective owner. This repository is not affiliated with or endorsed by Agriaffaires. Examples are released under the MIT license.</sub>
