<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=challenges-scraper"><img src="images/banner.png" alt="Challenges Scraper API by Piloterr – scrape Challenges data as JSON" width="100%"></a>
</p>

# Challenges Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Challenges Scraper API** lets you extract public data from Challenges as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Challenges Article API** — Get the headline, summary, author, date, section, image and text of a Challenges article from its URL, to monitor French business news.
- **Challenges Search API** — List article headlines, links and images from Challenges, a French business magazine, from its front page or a section URL, with a word filter.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Challenges Article API](#challenges-article-api) | `/v2/challenges/article` | 100 | Get the headline, summary, author, date, section, image and text of a Challenges article from its URL, to monitor French business news. |
| [Challenges Search API](#challenges-search-api) | `/v2/challenges/search` | 100 | List article headlines, links and images from Challenges, a French business magazine, from its front page or a section URL, with a word filter. |

## Table of contents

- [How it works](#how-it-works)
- [Challenges Article API](#challenges-article-api)
- [Challenges Search API](#challenges-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Challenges Article API

Get the headline, summary, author, date, section, image and text of a Challenges article from its URL, to monitor French business news.

`GET | POST https://api.piloterr.com/v2/challenges/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an article on challenges.fr, such as a url value returned by Challenges Search. A path starting with a slash is also accepted. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/challenges/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.challenges.fr/entreprise/des-prix-inferieurs-de-90-a-95-en-chine-le-boom-des-diamants-de-synthese-secoue-lindustrie-mondiale-des-pierres-naturelles_647793",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ChallengesArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.challenges.fr/entreprise/des-prix-inferieurs-de-90-a-95-en-chine-le-boom-des-diamants-de-synthese-secoue-lindustrie-mondiale-des-pierres-naturelles_647793",
});

const response = await fetch(`https://api.piloterr.com/v2/challenges/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ChallengesArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/challenges/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.challenges.fr/entreprise/des-prix-inferieurs-de-90-a-95-en-chine-le-boom-des-diamants-de-synthese-secoue-lindustrie-mondiale-des-pierres-naturelles_647793"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.challenges.fr/entreprise/defense/le-f-35-derriere-le-raid-aerien-sur-cuba-que-vaut-cet-avion-de-combat-a-temps-partiel-verita…",
  "title": "Le F-35 derrière le raid aérien sur Cuba : que vaut cet « avion de combat à temps partiel », véritable carton commercial ?",
  "authors": [
    "example"
  ],
  "section": "Entreprise",
  "image_url": "https://www.challenges.fr/_ipx/f_jpg&enlarge_true&s_1200x630/cha/static/2026-12/66992.HR_0.jpg%3FVersionId=94WlCmqzj94qRVCrEWq6WAC6pa27QL5M",
  "paragraphs": [
    "Dans la nuit de dimanche à lundi, les États-Unis ont frappé l’Île de Cuba, dans le but de détruire le programme de drones militaires du r…",
    "Après l’Iran, le F-35 a déchiré le ciel de la Havane cette nuit. Tôt ce lundi 28 décembre, Donald Trump a annoncé avoir mené un raid aéri…"
  ],
  "description": "Dans la nuit de dimanche à lundi, les États-Unis ont frappé l’Île de Cuba, dans le but de détruire le programme de drones militaires du r…",
  "published_at": "2026-12-28T12:30:00.000+01:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Names credited on the article, a journalist or the publication. |
| `section` | string | Section of the site the article belongs to. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Text of the page, one item per paragraph, at most 30. Can end with related headlines and site messages. |
| `description` | string | Summary printed under the headline. |
| `published_at` | string | Publication date and time, ISO 8601 with time zone. |

## Challenges Search API

List article headlines, links and images from Challenges, a French business magazine, from its front page or a section URL, with a word filter.

`GET | POST https://api.piloterr.com/v2/challenges/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Empty for the front page, a challenges.fr URL to list that page, or words that a front page headline must all contain. |
| `page` | number | — | Page of the collected list, 20 articles per page, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/challenges/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.challenges.fr/entreprise/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ChallengesSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.challenges.fr/entreprise/",
});

const response = await fetch(`https://api.piloterr.com/v2/challenges/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ChallengesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/challenges/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.challenges.fr/entreprise/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.challenges.fr/entreprise/defense/le-f-35-derriere-le-raid-aerien-sur-cuba-que-vaut-cet-avion-de-combat-a-temps-partiel-verita…",
      "title": "Que vaut vraiment le F-35, l’avion de combat derrière le raid sur Cuba ?",
      "image_url": "https://www.challenges.fr/_ipx/f_webp&enlarge_true&q_75&fit_cover&s_900x556/cha/static/2026-12/66992.HR_0.jpg%3FVersionId=94WlCmqzj94qRVC…"
    },
    {
      "url": "https://www.challenges.fr/entreprise/banque-et-assurance/entre-digital-et-conseil-les-nouvelles-strategies-des-banques-privees-pour-conqu…",
      "title": "Les banques privées à la conquête des entrepreneurs et grandes fortunes",
      "image_url": "https://www.challenges.fr/_ipx/f_webp&enlarge_true&q_75&fit_cover&s_380x228/cha/static/2026-12/65407.HR_0.jpg%3FVersionId=Sf7Ur4Na37K.FEf…"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 40
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Articles listed on the page: title, url and, when present, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (articles returned), total_results and total_pages of the collected list, and next, which is null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Challenges plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Challenges?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/challenges/article` **100**, `/v2/challenges/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper) for plans.

### What data does the Challenges API return?

Each endpoint returns structured JSON: **Challenges Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **Challenges Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate Challenges results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=challenges-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=challenges-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=challenges-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Challenges is a trademark of its respective owner. This repository is not affiliated with or endorsed by Challenges. Examples are released under the MIT license.</sub>
