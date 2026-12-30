<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pets4homes-scraper"><img src="images/banner.png" alt="Pets4Homes Scraper API by Piloterr – scrape Pets4Homes data as JSON" width="100%"></a>
</p>

# Pets4Homes Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Pets4Homes Scraper API** lets you extract public data from Pets4Homes as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Pets4Homes Ad API** — Read one Pets4Homes advert from its URL: price, breed, birth date, health flags, full text, photos and seller type.
- **Pets4Homes Search API** — Search pets for sale on Pets4Homes by keyword or sale URL, with price, breed, sex, date of birth, town and photo.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Pets4Homes Ad API](#pets4homes-ad-api) | `/v2/pets4homes/ad` | 100 | Read one Pets4Homes advert from its URL |
| [Pets4Homes Search API](#pets4homes-search-api) | `/v2/pets4homes/search` | 100 | Search pets for sale on Pets4Homes by keyword or sale URL, with price, breed, sex, date of birth, town and photo. |

## Table of contents

- [How it works](#how-it-works)
- [Pets4Homes Ad API](#pets4homes-ad-api)
- [Pets4Homes Search API](#pets4homes-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Pets4Homes Ad API

Read one Pets4Homes advert from its URL: price, breed, birth date, health flags, full text, photos and seller type.

`GET | POST https://api.piloterr.com/v2/pets4homes/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one advert on pets4homes.co.uk, with a path that starts with /classifieds/. A search URL or a keyword is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pets4homes/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Pets4HomesAd = {
  id?: string;
  sex?: string;
  url?: string;
  name?: string;
  breed?: string;
  image?: string;
  males?: number;
  price?: number;
  views?: number;
  images?: string[];
  females?: number;
  currency?: string;
  location?: string;
  vaccinated?: boolean;
  description?: string;
  seller_type?: string;
  microchipped?: boolean;
  date_of_birth?: string;
  price_display?: string;
  ready_to_leave?: string;
  kennel_registered?: boolean;
};

const params = new URLSearchParams({
  "query": "https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/",
});

const response = await fetch(`https://api.piloterr.com/v2/pets4homes/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Pets4HomesAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pets4homes/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "dab89cd4-fa73-4a3d-ae4c-4caf123b3b62",
  "sex": "3 males, 1 female",
  "url": "https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/",
  "name": "Kennel club registered labrador puppies available (yellow and black)",
  "breed": "Labrador Retriever",
  "image": "https://assets.pets4homes.co.uk/originalImages/0867220b-380a-4cb0-9e0f-8950419ad280/originalImage.jpeg",
  "males": 3,
  "price": 1500,
  "views": 1693,
  "images": [
    "https://assets.pets4homes.co.uk/originalImages/0867220b-380a-4cb0-9e0f-8950419ad280/originalImage.jpeg",
    "https://assets.pets4homes.co.uk/originalImages/04223884-5684-424b-89a4-897c0dc6fdea/originalImage.jpeg"
  ],
  "females": 1,
  "currency": "GBP",
  "location": "Bristol, Bristol City",
  "vaccinated": true,
  "description": "We have two beautiful labrador puppies available. This litter has been carefully bred for their gentle temperament and biddable nature. R…",
  "seller_type": "Breeder",
  "microchipped": true,
  "date_of_birth": "2026-11-17",
  "price_display": "£1,500",
  "ready_to_leave": "2027-01-12",
  "kennel_registered": true
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Advert identifier. |
| `sex` | string | Number of males and females in words. |
| `url` | string | Advert URL. |
| `name` | string | Advert title. |
| `breed` | string | Breed. |
| `image` | string | First photo. |
| `males` | integer | Number of males. |
| `price` | integer | Asking price, null when hidden. |
| `views` | integer | View count shown for the advert. |
| `images` | string[] | All photos. |
| `females` | integer | Number of females. |
| `currency` | string | Currency code. |
| `location` | string | Town and county. |
| `vaccinated` | boolean | Vaccination flag. |
| `description` | string | Full advert text. |
| `seller_type` | string | Kind of seller, such as Breeder, or null. |
| `microchipped` | boolean | Microchip flag. |
| `date_of_birth` | string | Date of birth, year-month-day. |
| `price_display` | string | Price with the pound sign. |
| `ready_to_leave` | string | Date from which the animals can leave. |
| `kennel_registered` | boolean | Registration flag, null when the advert has none. |

## Pets4Homes Search API

Search pets for sale on Pets4Homes by keyword or sale URL, with price, breed, sex, date of birth, town and photo.

`GET | POST https://api.piloterr.com/v2/pets4homes/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or the URL of a sale page on pets4homes.co.uk. A page value in the URL selects that page. The URL of a single advert is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pets4homes/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "labrador",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type Pets4HomesSearch = {
  results?: {
    id?: string;
    sex?: string;
    url?: string;
    name?: string;
    breed?: string;
    image?: string;
    price?: number;
    summary?: string;
    currency?: string;
    location?: string;
    date_of_birth?: string;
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
  "query": "labrador",
});

const response = await fetch(`https://api.piloterr.com/v2/pets4homes/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as Pets4HomesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pets4homes/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "labrador"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "dab89cd4-fa73-4a3d-ae4c-4caf123b3b62",
      "sex": "3 males, 1 female",
      "url": "https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/",
      "name": "Kennel club registered labrador puppies available (yellow and black)",
      "breed": "Labrador Retriever",
      "image": "https://assets.pets4homes.co.uk/originalImages/0867220b-380a-4cb0-9e0f-8950419ad280/originalImage.jpeg",
      "price": 1500,
      "summary": "We have two beautiful labrador puppies available. This litter has been carefully bred for their gentle temperament and biddable nature. R…",
      "currency": "GBP",
      "location": "Bristol, Bristol City",
      "date_of_birth": "2026-11-17",
      "price_display": "£1,500"
    },
    {
      "id": "4e1cf9a1-f7a4-434a-a60a-d75891e4c813",
      "sex": "7 males, 1 female",
      "url": "https://www.pets4homes.co.uk/classifieds/roxcdah26-lovely-labrador-puppies-for-sale-bangor/",
      "name": "Lovely Labrador puppies for sale",
      "breed": "Labrador Retriever",
      "image": "https://assets.pets4homes.co.uk/originalImages/4cc4c96a-ce9a-4a95-9593-ed0ccf16e0a4/originalImage.jpeg",
      "price": 950,
      "summary": "Seren, our family pet has had 8 lovely puppies (7 boys and 1 girl). These friendly and playful puppies are looking for their forever home…",
      "currency": "GBP",
      "location": "Bangor, Gwynedd",
      "date_of_birth": "2026-10-21",
      "price_display": "£950"
    }
  ],
  "pagination": {
    "next": "https://www.pets4homes.co.uk/sale/pets/?keyword=labrador&page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 19,
    "total_results": 399
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Adverts of the page: id, name, url, price, price_display, currency, location, breed, sex, date_of_birth, summary and image. |
| `results[].id` | string |  |
| `results[].sex` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].breed` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].summary` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].date_of_birth` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (adverts returned), total_results, total_pages and next, the URL of the following page or null. |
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
- **One API key, hundreds of sources** — Pets4Homes plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Pets4Homes?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/pets4homes/ad` **100**, `/v2/pets4homes/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper) for plans.

### What data does the Pets4Homes API return?

Each endpoint returns structured JSON: **Pets4Homes Ad** — `id`, `sex`, `url`, `name`, `breed`, `image`; **Pets4Homes Search** — `results[]`, `results[].id`, `results[].sex`, `results[].url`, `results[].name`, `results[].breed`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pets4homes-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pets4homes-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pets4homes-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Pets4Homes is a trademark of its respective owner. This repository is not affiliated with or endorsed by Pets4Homes. Examples are released under the MIT license.</sub>
