# claude-research-skill

A research skill for [Claude Code](https://claude.com/claude-code) that optimizes for **being right** rather than for looking thorough.

Most AI research fails the same way: it searches widely, summarizes confidently, and quietly builds on a claim that came from a blog post citing another blog post. The answer sounds authoritative and collapses the moment someone who knows the field asks *"how do you know?"*

The failure this prevents isn't laziness. It's a competent agent, under time
pressure, accepting a plausible secondary source, hedging the language slightly,
and shipping a claim it never checked.

## The Iron Law

```
NO CLAIM WITHOUT A TRACEABLE SOURCE OR A TEST YOU RAN
```

Three ways that gets violated while feeling compliant:

- **Hedging is not verifying.** "Reportedly", "appears to" converts an unchecked
  claim into one you've now published with a disclaimer. Trace it or cut it.
- **Attribution is not verification.** "According to X" counts only if you read X.
  Citing a source you found quoted elsewhere is citing the quoter.
- **Volume is not evidence.** Ten searches surfacing the same summary is one
  source, read ten times.

The skill ships a **rationalization table** (eleven excuses with their rebuttals)
and a **red-flags list** — phrases like *"studies show"*, *"widely regarded as"*,
or reaching for a hedge word, that signal you're about to ship something
unverified.

---

## Install

### As a plugin (recommended)

In Claude Code:

```
/plugin marketplace add sahanaa0420/claude-research-skill
/plugin install research@sahanaa0420-skills
```

Then invoke it with `/research:research`, or just describe what you need — the
skill is written to trigger on its own when a question needs to hold up.

Updating later is `/plugin update research@sahanaa0420-skills`.

### Manual

If you'd rather not use the plugin system:

```bash
git clone https://github.com/sahanaa0420/claude-research-skill.git
cd claude-research-skill

./install.sh       # macOS / Linux
.\install.ps1      # Windows (PowerShell)
```

Both scripts back up any existing files to `.bak` before writing. Or copy the
two files by hand:

```
skills/research/SKILL.md   →  ~/.claude/skills/research/SKILL.md
agents/research-leg.md     →  ~/.claude/agents/research-leg.md
```

Installed this way it's invoked as `/research`.

---

## What it does

### Phase 0 — Pin down what's actually being asked
The real question (often narrower or broader than what was typed), the decision it serves, the depth needed, and **who will push back on the answer**. You write for that person.

### Phase 1 — Ground truth, from primary sources, before any fan-out
The base layer is never delegated and never built from secondary material.

| Researching | Primary source | Not |
|---|---|---|
| a scientific claim | the paper, its methods and data | the press release |
| a library or tool | source repo, release notes, issue tracker | README claims, tutorials |
| a product or vendor | their own docs and pricing, plus an independent test | comparison blogs |
| a company or market | filings, annual reports, regulator databases | analyst summaries |
| a law or regulation | the statute text, official guidance | legal-blog explainers |
| a standard or protocol | the RFC / spec | implementation guides |
| a dataset | datasheet, originating paper, authors' notebooks | tutorials built on it |
| a historical or news claim | contemporaneous records | later retellings |
| someone's stated view | their own words, in full context | quotes inside articles |
| a benchmark number | the exact table, exact configuration | leaderboards, aggregators |

Three patterns that repeatedly turn out to be the whole answer:

1. **Generic advice about a topic is usually written for a different configuration of that topic.** The guide assumes a setup that isn't yours; the benchmark ran on hardware you don't have; the regulation has an exemption that applies to you. The mismatch is often where all the value is.
2. **A number everyone quotes is often from a different study than the one at hand.** Trace headline figures to the exact table, configuration and population before repeating them.
3. **Consensus is evidence about belief, not about truth.** Ten sources agreeing usually means nine copied one. Find the origin.

### Phase 2 — Parallel fan-out
3–5 `research-leg` subagents on **disjoint questions**, each owning exactly one output file, each handed the Phase 1 facts table, each returning ≤400 words so the orchestrator's context survives reconciliation.

### Phase 3 — Reconcile; contradictions are the product
When a leg contradicts the base layer, it gets chased to a primary source — not averaged, not quietly resolved in favour of what was already written. Corrections propagate to everything downstream. Flattering claims that the evidence undercuts get killed.

### Phase 4 — Verify what's verifiable
| Claim type | Check |
|---|---|
| Runnable | Run it. Install, import, execute, check the version. |
| Numeric | Recompute independently. Repeated numbers get repeated wrong. |
| Single-sourced | Find a genuinely independent second source — not one citing the first. |
| Consensus | Actively hunt the strongest disconfirming case. |
| Comparative | Find or run the head-to-head. An asserted comparison is a guess. |
| Unverifiable | Say so, and say what evidence would settle it. |

When a check fails, the failure gets published. *"We tested the obvious approach and it made things worse, here are the numbers"* is stronger than the approach having worked.

### Phase 5 — Deliver in the right shape
Chat answer / brief / report / kit-with-working-code. The smallest shape that carries the answer.

---

## It scales down

Reaching for this is cheap — it is not a heavyweight ritual for every question.

- **A settled fact** → primary source, verify, answer. One or two tool calls.
- **A single real question** → Phase 1 and 4 only. No fan-out.
- **Contested, or you'll be challenged on it** → the full thing.

Two things never drop, at any size: **primary sources**, and **verifying what's verifiable**.

---

## The honesty rules

These override any pull toward a stronger-looking answer.

- Distinguish *verified* from *inferred* from *plausible* on every claim that matters. Volume of research is not evidence.
- Report what couldn't be verified **in the deliverable itself**, not just in passing.
- A subagent finding the orchestrator wrong is the fan-out working. Route the correction through; don't defend the earlier version.
- Parallel agents share one model's blind spots. Their agreement is weak evidence; a primary source is strong evidence.
- If the honest answer is *"this is genuinely unsettled"* or *"this can't be established from available sources"* — say that. An overclaimed answer fails at exactly the moment it's relied on.

---

## What's in the box

```
.claude-plugin/plugin.json       plugin manifest
.claude-plugin/marketplace.json  lets the repo be added as a marketplace
skills/research/SKILL.md         the method
agents/research-leg.md           the subagent one research leg runs as
```

`research-leg` is separate on purpose. What makes the fan-out work isn't parallelism, it's that each leg **reports contradictions upward instead of silently working around them.** A single agent can't reproduce that — it has nothing to contradict.

---

## Requirements

Claude Code with skills and subagents enabled. No dependencies, no API keys, no build step — two markdown files.

---

## License

MIT — see [LICENSE](LICENSE).
