# Chopping Block for Hermes

A tiny Hermes Agent skill that lets people ask from a channel:

```text
Perform Chopping Block on VICR
```

Hermes then researches the ticker, pulls live price data, uses official company documents for the fundamentals, and replies back in the same channel with a Peter Lynch style Chopping Block report.

This is not a portfolio reviewer. It is for single-stock requests from Telegram, WhatsApp, Discord, Slack, or any Hermes gateway channel.

## What it does

When someone types:

```text
Perform Chopping Block on VICR
```

Hermes will:

1. Identify the ticker.
2. Pull a live stock price and timestamp.
3. Find official company documents.
4. Use earnings releases, investor presentations, company IR pages, or SEC filings for financial facts.
5. Calculate revenue growth, EPS leverage, forward P/E, raw PEG, and sandbagged PEG when data is available.
6. Reply in the same channel with a clean mobile-friendly report.

## What it does not do

- It does not give financial advice.
- It does not manage a portfolio.
- It does not use analyst articles or blogs as source of truth.
- It does not guarantee every ticker has enough official data for a full report.

## Beginner setup

### Step 1: Install Hermes Agent

Open Terminal and run:

```bash
curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash
```

Close Terminal and open it again.

Check Hermes installed:

```bash
hermes --version
```

### Step 2: Run Hermes setup

Start the setup wizard:

```bash
hermes setup
```

Recommended beginner choices:

1. **Model provider**: choose a provider you already have an API key for.
   - Easiest paid option: OpenAI or Anthropic.
   - Flexible option: OpenRouter.
2. **Model**: choose a strong model that can browse and reason well.
   - Good examples: GPT-4.1, GPT-4o, Claude Sonnet, Gemini Pro, or another strong current model.
3. **Tools**: enable web/search tools.
   - You need web or search access so Hermes can find live prices and official company documents.
4. **Memory**: optional. You can leave defaults.
5. **Gateway**: choose the channel you want to use.
   - Telegram is usually the easiest.
   - Discord and Slack are also straightforward.
   - WhatsApp may need extra setup depending on your environment.

If you skip gateway setup the first time, you can run it later:

```bash
hermes gateway setup
```

### Step 3: Clone this repo

```bash
git clone https://github.com/mehulkapadia5/chopping-block-hermes.git
cd chopping-block-hermes
```

### Step 4: Install the Chopping Block skill

```bash
chmod +x install.sh
./install.sh
```

Then restart Hermes, or type this inside Hermes:

```text
/reload-skills
```

### Step 5: Make sure web tools are enabled

Run:

```bash
hermes tools
```

Enable at least one of these:

- `web`
- `search`
- `browser`, optional but useful

After changing tools, start a new Hermes session or type:

```text
/reset
```

### Step 6: Connect your channel

Run:

```bash
hermes gateway setup
```

Pick your platform, such as Telegram, Discord, Slack, or WhatsApp.

Then start the gateway:

```bash
hermes gateway run
```

For a background service:

```bash
hermes gateway install
hermes gateway start
```

### Step 7: Ask from your channel

In your connected channel, send:

```text
Perform Chopping Block on VICR
```

You can replace `VICR` with any ticker:

```text
Perform Chopping Block on MU
Perform Chopping Block on NVDA
Perform Chopping Block on AMKR
```

Hermes should reply in that same channel with the final report.

## Optional: Use it from the terminal

You can also run:

```bash
hermes -s chopping-block-channel
```

Then type:

```text
Perform Chopping Block on VICR
```

Or one-shot:

```bash
hermes chat -s chopping-block-channel -q "Perform Chopping Block on VICR"
```

## Expected report format

The report will look roughly like this:

```text
CHOPPING BLOCK: VICR
Company: Vicor Corporation
Price: $... as of ...
Source policy: official company docs for fundamentals, live quote source for price.

1. Business category
...

2. Growth quality
...

3. Earnings quality
...

4. Valuation sanity
...

5. Chopping Block scorecard
...

6. Final verdict
...

Sources
...

Not financial advice.
```

## Source policy

For fundamentals, Hermes should only use:

- Company investor relations pages
- Earnings releases
- Investor presentations
- SEC filings
- Official exchange filings

For live price, Hermes can use a quote source such as Perplexity Finance, Yahoo Finance, Stooq, Google Finance, Nasdaq, or another live quote source.

## Troubleshooting

### Hermes says it cannot browse

Run:

```bash
hermes tools
```

Enable `web` or `search`, then restart Hermes or type `/reset`.

### The skill does not trigger

Inside Hermes, type:

```text
/skill chopping-block-channel
```

Then retry:

```text
Perform Chopping Block on VICR
```

### The channel does not reply

Check gateway status:

```bash
hermes gateway status
```

Restart it:

```bash
hermes gateway restart
```

### WhatsApp does not send replies

WhatsApp setup can require a home channel or platform-specific configuration. Run:

```bash
hermes gateway setup
```

Then follow the WhatsApp instructions shown by Hermes.

## License

MIT
