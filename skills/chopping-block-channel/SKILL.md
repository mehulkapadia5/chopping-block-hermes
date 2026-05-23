---
name: chopping-block-channel
description: Run a Peter Lynch style Chopping Block stock analysis from a channel request like "Perform Chopping Block on VICR".
version: 1.0.0
author: Mehul Kapadia
license: MIT
platforms: [macos, linux, windows]
metadata:
  hermes:
    tags: [stocks, finance, earnings, lynch, channel]
---

# Chopping Block Channel Skill

Use this skill whenever a user asks for a single-stock Chopping Block analysis, especially messages like:

- `Perform Chopping Block on VICR`
- `Run Chopping Block on MU`
- `Chopping Block analysis for SNDK`
- `Do Lynch chopping block for AMKR`

The goal is to reply directly in the same channel with a concise, source-disciplined report.

## Core rules

1. Analyze one ticker at a time unless the user clearly asks for multiple.
2. Pull current live price and timestamp from a finance source such as Perplexity Finance, Yahoo Finance, Stooq, Nasdaq, Google Finance, or another live quote source.
3. Use official sources for operating numbers and business evidence:
   - Company investor relations pages.
   - Latest earnings release.
   - Latest investor presentation.
   - SEC filings or official exchange filings.
4. Do not use news articles, analyst notes, blogs, social posts, or AI summaries as sources of truth for revenue, EPS, margins, cash flow, debt, guidance, or management commentary.
5. If an official number is not found, write `not provided in official docs` instead of guessing.
6. Keep the channel report readable. No dense tables. Use short sections and bullets.
7. Include a short `Not financial advice` line at the end.

## Workflow

### 1. Parse the request

Extract the ticker symbol from the message. If unclear, ask one short clarification question.

Examples:

- `Perform Chopping Block on VICR` means ticker `VICR`.
- `Run chopping block for Micron` means search the company and confirm ticker if needed.

### 2. Get live quote

Find current price and timestamp. Prefer a live finance page or quote API reachable through tools.

Record:

- Ticker
- Company name
- Share price
- Quote timestamp
- Quote source

### 3. Find official documents

Find the latest quarter's official materials:

- Earnings release
- Investor presentation, if available
- SEC 8-K, 10-Q, or 10-K when needed

Accept company IR and SEC as source of truth. Search engines are allowed for discovery only.

### 4. Extract the minimum facts

Use official documents to capture:

- Revenue, latest quarter and prior-year quarter.
- Gross margin or gross profit, if available.
- Operating income or operating margin.
- Net income.
- Diluted EPS, GAAP and non-GAAP if available.
- Operating cash flow.
- Capital expenditure.
- Free cash flow, if stated or computable.
- Cash and investments.
- Total debt.
- Next-quarter or full-year guidance, especially EPS guidance.
- Demand signals from management commentary, backlog, orders, capacity, pricing, supply, customer demand.

### 5. Calculate deterministic metrics

Calculate in code or explicitly show the formula:

- Revenue growth: `(current revenue - prior-year revenue) / prior-year revenue`.
- EPS growth: `(current EPS - prior-year EPS) / abs(prior-year EPS)` when meaningful.
- EPS leverage: `EPS growth / revenue growth` when both are meaningful.
- Forward annual EPS: next-quarter EPS guidance midpoint multiplied by 4, if available.
- Forward P/E: `current price / forward annual EPS`.
- Raw PEG: `forward P/E / raw growth rate`.
- Sandbagged PEG: apply a 50% haircut to the growth rate first, then calculate PEG.

If prior-year EPS is negative, or the company swings from loss to profit, mark EPS growth and PEG as `not meaningful` unless official guidance gives a cleaner basis.

## Report format

Use this exact shape unless the user asks otherwise:

```text
CHOPPING BLOCK: TICKER
Company: ...
Price: $... as of ...
Source policy: official company docs for fundamentals, live quote source for price.

1. Business category
Fast grower / stalwart / cyclical / turnaround / asset play / slow grower / unclear.
Short explanation.

2. Growth quality
Revenue: ... YoY
EPS: ... YoY or not meaningful
Margins: ...
Demand signal: ...
Verdict: Pass / Watch / Fail

3. Earnings quality
Cash flow: ...
Balance sheet: ...
Adjustments or risks: ...
Verdict: Pass / Watch / Fail

4. Valuation sanity
Forward P/E: ...
Raw growth: ...
Sandbagged growth: ...
Sandbagged PEG: ...
Verdict: Pass / Watch / Fail / Not meaningful

5. Chopping Block scorecard
Business quality: Pass / Watch / Fail
Growth quality: Pass / Watch / Fail
EPS leverage: Pass / Watch / Fail / Not meaningful
Margins: Pass / Watch / Fail
Free cash flow: Pass / Watch / Fail / Not provided
Balance sheet: Pass / Watch / Fail
Demand signal: Pass / Watch / Fail
Valuation: Pass / Watch / Fail / Not meaningful

6. Final verdict
Core / Keep / Watch / Trim candidate / Avoid for now
Plain-English reason in 3 to 5 bullets.

What would change my mind
- Bull case trigger: ...
- Bear case trigger: ...

Sources
- Official doc 1
- Official doc 2
- Quote source

Not financial advice.
```

## Tone

- Plain English.
- Direct and useful.
- Avoid hype.
- Separate facts from interpretation.
- If data is missing, say so.

## Channel behavior

When this is triggered from Telegram, WhatsApp, Discord, Slack, or another Hermes gateway channel:

1. Do the research using available web tools.
2. Reply in the same channel.
3. Keep the answer readable on mobile.
4. If the report is long, use clear headings instead of tables.

## Example trigger

User:

```text
Perform Chopping Block on VICR
```

Assistant should research Vicor using current price plus official documents, then post the final report in the channel.
