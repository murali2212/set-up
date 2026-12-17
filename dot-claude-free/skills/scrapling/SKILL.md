---
name: scrapling
description: "Web scraping and data extraction using the Scrapling library - fast, resilient scraping with CSS/XPath selectors, auto-retry, and JavaScript rendering support."
homepage: https://github.com/scrapling/scrapling
metadata:
  openclaw:
    requires:
      bins: ["scrapling"]
    install:
      - id: "uv"
        kind: "uv"
        package: "scrapling"
        bins: ["scrapling"]
        label: "Install Scrapling (uv)"
---

# Scrapling

Fast, resilient web scraping library for Python. Use when you need to extract structured data from web pages without full browser automation.

## When to Use

- Structured data extraction from HTML (tables, lists, product info, articles)
- CSS/XPath selector-based scraping
- When JavaScript rendering is needed but full browser automation is overkill
- Batch scraping with built-in retry, timeout, and concurrency controls
- When you need middleware for headers, cookies, proxies, rate limiting

## When NOT to Use

- Interactive tasks (click, type, navigate, login flows) → use `browser-use`
- Screenshots or visual verification → use `browser-use`
- Complex SPA navigation → use `browser-use`

## Quick Start

```python
from scrapling import AdaptiveSpider

class MySpider(AdaptiveSpider):
    name = "example"
    start_urls = ["https://example.com"]
    
    def parse(self, response):
        yield {
            "title": response.css("h1::text").get(),
            "links": response.css("a::attr(href)").getall(),
        }

# Run: scrapling run myspider.py -o output.json
```

## Key Features

- **AdaptiveSpider** - Auto-handles pagination, retries, rotating user agents
- **CSS/XPath selectors** - Familiar syntax, `response.css()`, `response.xpath()`
- **Middleware stack** - Headers, cookies, proxies, rate limiting, caching
- **JavaScript rendering** - Optional Playwright integration for JS-heavy sites
- **Export formats** - JSON, JSONL, CSV, SQLite

## Common Patterns

```python
# Single page extraction
from scrapling.fetchers import Fetcher
page = Fetcher.get("https://example.com")
title = page.css("h1::text").get()

# With middleware (rate limit, retries)
from scrapling.middlewares import RateLimitMiddleware, RetryMiddleware
fetcher = Fetcher(middlewares=[RateLimitMiddleware(rate=2), RetryMiddleware(times=3)])

# JavaScript rendering
page = Fetcher.get("https://spa-site.com", render_js=True)
```

## Installation

```bash
uv pip install scrapling
# or with JS rendering support:
uv pip install "scrapling[playwright]"
```

## Resources

- Docs: https://scrapling.readthedocs.io
- GitHub: https://github.com/scrapling/scrapling
