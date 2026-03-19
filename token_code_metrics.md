# TokenCodeMetrics

The right mental model is this:

**Context window size does not map directly to total repo size.** It maps to the **working set** Copilot can keep in play for one interaction: your prompt, attached/open files, any retrieved references, prior chat turns that are still carried forward, and the model’s output budget. In GitHub Copilot, that means thinking in terms of what code is actually being pulled into the current interaction rather than the full repository.

For model tiers currently relevant to Copilot, the practical window buckets are roughly **200k**, **256k**, **400k**, and **~1.0M–1.05M** tokens, depending on model.

A second key point: the window must cover both **input and output**.

So the sizing question is not:

> “Is my repo smaller than the model’s context window?”

It is:

> “Is the code I need for this task, plus chat history, plus instructions, plus output reserve, comfortably smaller than the model’s working window?”

## A sizing method you can actually use

Use this formula:

**Working-set tokens**  
= direct code tokens  
+ dependency-halo tokens  
+ conversation carryover  
+ instruction overhead  
+ output reserve

Then choose a model where:

**Working-set tokens ≤ 50% to 65% of context window**

Use **50%** for refactors, debugging, or anything iterative, and **65%** only for short, focused Q&A.

Why leave that much headroom? Because Copilot is not just holding raw code. It is also holding your request, references, intermediate context, and the answer it has to generate.

## Convert code size into tokens

A safe engineering estimate for code is:

**1 token ≈ 3 characters of source text**

That is conservative enough for punctuation-heavy code, identifiers, braces, XML, JSON, and config files.

So:

**Estimated code tokens ≈ total source characters / 3**

Then:

**Estimated working-set lines of code ≈ (tokens × 3) / average chars per line**

For typical C# business code, using **40–60 chars per line** is a reasonable planning band.

## Practical thresholds by model tier

Using the conservative rule above and reserving **50% of the window** for actual code payload:

| Model tier | Window | Safe code-token budget | Safe code characters | Approx LOC at 40–60 chars/line |
|---|---:|---:|---:|---:|
| Small long-context | 200k | 100k | 300k | 5k–7.5k |
| Mid | 256k | 128k | 384k | 6.4k–9.6k |
| Large | 400k | 200k | 600k | 10k–15k |
| Very large | 1,000k | 500k | 1.5M | 25k–37.5k |
| Very large+ | 1,048,576 | 524k | 1.57M | 26.2k–39.3k |
| Very large++ | 1,050,000 | 525k | 1.575M | 26.3k–39.4k |

These numbers are **not repo-size limits**. They are the approximate amount of code you can safely keep in one conversation turn’s active working set.

## What to measure in your project

For a real codebase, measure these three things:

### 1. Direct task footprint
The files you know the model must read to answer correctly.  
Example: controller + service + DTO + interface + test.

### 2. Dependency halo
Adjacent files that become necessary once the model starts following calls or contracts.  
Example: base classes, DI registration, config, shared utilities, EF mappings, SQL, view models.

### 3. Session baggage
Prior chat turns, pasted logs, stack traces, earlier generated code, and your expected answer length.

A good planning rule:

- Simple localized task: halo = **25%** of direct footprint
- Normal feature work: halo = **50%**
- Cross-cutting refactor: halo = **100%** or more

## Concrete examples

### Example 1: small bug fix
You need:
- 4 files
- total source text: 90,000 characters

Estimate:
- direct code = 90,000 / 3 = **30k tokens**
- halo at 50% = **15k**
- session baggage = **8k**
- output reserve = **12k**

Total working set = **65k tokens**

That fits comfortably in a **200k** model.

### Example 2: medium feature slice
You need:
- 12 files
- total source text: 360,000 characters

Estimate:
- direct code = 360,000 / 3 = **120k**
- halo at 50% = **60k**
- session baggage = **10k**
- output reserve = **20k**

Total working set = **210k tokens**

That is already beyond a comfortable 200k model.  
A **400k** model is the right class here.

### Example 3: subsystem audit
You need:
- 40 files
- total source text: 1,200,000 characters

Estimate:
- direct code = **400k**
- halo at 50% = **200k**
- session baggage = **15k**
- output reserve = **25k**

Total working set = **640k tokens**

That is **1M-class territory**. A 400k model is too small unless you summarize or split the work.

## The metric I would actually use

For model selection, define this:

**Task Fit Ratio = working-set tokens / context window**

Interpret it like this:

- **≤ 0.35**: very comfortable
- **0.35 to 0.50**: good
- **0.50 to 0.65**: workable, but you are relying on good prompt discipline
- **0.65 to 0.80**: risky
- **> 0.80**: split the task or upgrade model tier

That gives you a clean way to compare a project slice against a model.

## What this means for GitHub Copilot specifically

In Copilot, especially in IDE chat, you should not think “entire solution.” You should think “how much code am I asking it to reason over right now?” The best operational rule is:

**Choose the smallest model whose window cleanly fits your typical task slice, not your full repo.**

A practical mapping:

- **200k class**: file-level fixes, narrow explanations, small feature edits
- **256k class**: slightly larger slices, still mostly localized work
- **400k class**: multi-file feature work, moderate refactors, larger debugging sessions
- **1M class**: subsystem understanding, architecture tracing, large audits, wide refactors, or very long sessions

## The most useful solid metric

If you want one number to track per task, use:

**Estimated task tokens = (characters in relevant files / 3) × 1.5 + 15,000**

Where:
- `/ 3` converts code characters to conservative tokens
- `× 1.5` adds a normal dependency halo
- `+ 15,000` reserves room for prompt, carryover, and answer

Example:
- 300,000 chars of relevant code
- estimated task tokens = (300,000 / 3) × 1.5 + 15,000
- = 100,000 × 1.5 + 15,000
- = **165,000 tokens**

That is fine on **400k**, borderline on **200k** if the session gets long, and comfortable on **1M**.

