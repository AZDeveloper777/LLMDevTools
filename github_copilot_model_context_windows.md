# GitHub Copilot model context windows for Visual Studio

This table is now filtered using GitHub’s **current supported-models page for Copilot clients**, not the older Visual Studio-specific built-in-model article.

## Scope used for this table

Included here:

- Models GitHub currently lists in Copilot
- Filtered to models that are available in **Visual Studio** for Copilot Chat
- With the current **premium request multiplier** for paid plans
- With the provider’s **published context window** where separately published

Excluded here:

- Models GitHub explicitly notes are **not** supported in Visual Studio even though they exist elsewhere in Copilot clients
  - GPT-5.1-Codex
  - GPT-5.1-Codex-Mini

## Important caveats

- Model availability is subject to change.
- GitHub’s Copilot docs and provider docs can drift slightly.
- Some fine-tuned/internal models do **not** have separately published context windows.
- Gemini 3 Pro is still listed by GitHub Copilot, but Google’s Gemini docs say that **Gemini 3 Pro Preview shut down on March 9, 2026**.

## Table

| Model | Provider | Release status in Copilot | Published context window | Relative token cost in Copilot (paid-plan premium request multiplier) | Notes |
|---|---|---|---:|---:|---|
| Claude Haiku 4.5 | Anthropic | GA | 200,000 | 0.33 | Included in current GitHub Copilot model catalog |
| Claude Opus 4.5 | Anthropic | GA | 200,000 | 3 | Included in current GitHub Copilot model catalog |
| Claude Opus 4.6 | Anthropic | GA | 1,000,000 | 3 | Full 1M context documented by Anthropic |
| Claude Opus 4.6 (fast mode) | Anthropic | Public preview | Not separately published | 30 | GitHub lists the model and multiplier; Anthropic does not separately publish a distinct fast-mode context window on the source page I used |
| Claude Sonnet 4 | Anthropic | GA | 200,000 standard; 1,000,000 extended beta | 1 | Anthropic documents 1M beyond 200k with beta header |
| Claude Sonnet 4.5 | Anthropic | GA | 200,000 standard; 1,000,000 extended beta | 1 | Anthropic documents 1M beyond 200k with beta header |
| Claude Sonnet 4.6 | Anthropic | GA | 1,000,000 | 1 | Full 1M context documented by Anthropic |
| Gemini 2.5 Pro | Google | GA | 1,048,576 | 1 | Included in current GitHub Copilot model catalog |
| Gemini 3 Flash | Google | Public preview | 1,048,576 | 0.33 | Included in current GitHub Copilot model catalog |
| Gemini 3 Pro | Google | Public preview | 1,048,576 | 1 | GitHub lists it, but Google says Gemini 3 Pro Preview shut down March 9, 2026 |
| Gemini 3.1 Pro | Google | Public preview | 1,048,576 | 1 | Included in current GitHub Copilot model catalog |
| GPT-4.1 | OpenAI | GA | 1,047,576 | 0 | Included in current GitHub Copilot model catalog |
| GPT-5 mini | OpenAI | GA | 400,000 | 0 | Included in current GitHub Copilot model catalog |
| GPT-5.1 | OpenAI | GA | 400,000 | 1 | Included in current GitHub Copilot model catalog |
| GPT-5.1-Codex-Max | OpenAI | GA | 400,000 | 1 | Included here because GitHub’s Visual Studio exclusion note only calls out GPT-5.1-Codex and GPT-5.1-Codex-Mini |
| GPT-5.2 | OpenAI | GA | 400,000 | 1 | Included in current GitHub Copilot model catalog |
| GPT-5.2-Codex | OpenAI | GA | 400,000 | 1 | Included in current GitHub Copilot model catalog |
| GPT-5.3-Codex | OpenAI | GA | 400,000 | 1 | Included in current GitHub Copilot model catalog |
| GPT-5.4 | OpenAI | GA | 1,050,000 | 1 | Included in current GitHub Copilot model catalog |
| GPT-5.4 mini | OpenAI | GA | 400,000 | 0.33 | Included in current GitHub Copilot model catalog |
| Grok Code Fast 1 | xAI | GA | 256,000 | 0.25 | Included in current GitHub Copilot model catalog |
| Raptor mini | Fine-tuned GPT-5 mini | Public preview | Not separately published | 0 | Fine-tuned/internal model; GitHub does not publish a separate context window |
| Goldeneye | Fine-tuned GPT-5.1-Codex | Public preview | Not separately published | Not separately published for paid plans | Fine-tuned/internal model; GitHub does not publish a separate context window and its multiplier row is unusual |

## Models deliberately excluded from this Visual Studio-filtered table

GitHub’s supported-models page explicitly calls out these exceptions, so I excluded them:

- **GPT-5.1-Codex** — GitHub says this is supported in VS Code, JetBrains, Xcode, and Eclipse
- **GPT-5.1-Codex-Mini** — GitHub says this is supported in VS Code, JetBrains, Xcode, and Eclipse

## Cheapest currently listed options in this Visual Studio-filtered set

By GitHub Copilot paid-plan multiplier:

- **0x**: GPT-4.1, GPT-5 mini, Raptor mini
- **0.25x**: Grok Code Fast 1
- **0.33x**: Claude Haiku 4.5, Gemini 3 Flash, GPT-5.4 mini
- **1x**: Claude Sonnet 4 / 4.5 / 4.6, Gemini 2.5 Pro, Gemini 3 Pro, Gemini 3.1 Pro, GPT-5.1, GPT-5.1-Codex-Max, GPT-5.2, GPT-5.2-Codex, GPT-5.3-Codex, GPT-5.4

## Largest published context windows in this Visual Studio-filtered set

- **GPT-5.4** — 1,050,000
- **Gemini 2.5 Pro / Gemini 3 Flash / Gemini 3 Pro / Gemini 3.1 Pro** — 1,048,576
- **GPT-4.1** — 1,047,576
- **Claude Opus 4.6 / Claude Sonnet 4.6** — 1,000,000
- **Claude Sonnet 4 / 4.5** — up to 1,000,000 in extended/beta mode

## Why the previous version was wrong

The prior revision over-filtered to a narrower Visual Studio article that only described a built-in curated model list. That excluded models that GitHub’s current cross-client Copilot catalog still lists for Visual Studio usage, including **Claude Haiku 4.5**.

