# GroundTruth — research skills for Claude Code

**GroundTruth is a [Claude Code](https://claude.com/claude-code) plugin that makes AI research verifiable.** It enforces primary sources, traceable claims, and verification before anything is stated as fact — so the answer holds up when someone who knows the field asks *"how do you know?"*

Most AI research fails the same way: it searches widely, summarizes confidently, and quietly builds on a claim that came from a blog post citing another blog post.

The failure isn't laziness. It's a competent agent, under time pressure, accepting a plausible secondary source, hedging the language slightly, and shipping a claim it never checked.

---

## The Iron Law

```
NO CLAIM WITHOUT A TRACEABLE SOURCE OR A TEST YOU RAN
```

Three ways that gets violated while feeling compliant:

- **Hedging is not verifying.** "Reportedly", "appears to" converts an unchecked claim into one you've now published with a disclaimer. Trace it or cut it.
- **Attribution is not verification.** "According to X" counts only if you read X. Citing a source you found quoted elsewhere is citing the quoter.
- **Volume is not evidence.** Ten searches surfacing the same summary is one source, read ten times.

The skill ships a **rationalization table** (eleven excuses with rebuttals) and a **red-flags list** — phrases like *"studies show"*, *"widely regarded as"*, or reaching for a hedge word, which signal you're about to ship something unverified.

---

## Install

### As a plugin (recommended)

In Claude Code:

```
/plugin marketplace add sahanaa0420/groundtruth
/plugin install groundtruth@sahanaa0420-skills
```

Invoke with `/groundtruth:research`, or just describe what you need — the skill is written to trigger on its own when a claim is about to be stated as fact.

Update later with `/plugin update groundtruth@sahanaa0420-skills`.

### Manual

```bash
git clone https://github.com/sahanaa0420/groundtruth.git
cd groundtruth

./install.sh       # macOS / Linux
.\install.ps1      # Windows (PowerShell)
```

Both scripts back up existing files to `.bak` before writing. Or copy by hand:

```
skills/research/SKILL.md   →  ~/.claude/skills/research/SKILL.md
agents/research-leg.md     →  ~/.claude/agents/research-leg.md
```

Installed this way it's invoked as `/research`.

---

## The method

### Phase 0 — What is actually being asked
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
2. **A number everyone quotes is often from a different study than the one at hand.** Trace to the exact table, configuration, population, year.
3. **Consensus is evidence about belief, not truth.** Ten sources agreeing usually means nine copied one. Find the origin.

### Phase 2 — Parallel fan-out
3–5 `research-leg` subagents on **disjoint questions**, each owning exactly one output file, each handed the Phase 1 facts table, each returning ≤400 words so the orchestrator's context survives reconciliation.

### Phase 3 — Reconcile; contradictions are the product
When a leg contradicts the base layer, it gets chased to a primary source — not averaged, not quietly resolved in favour of what was already written. Corrections propagate to everything downstream. Flattering claims the evidence undercuts get killed.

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

This is not a ritual for every question.

- **A settled fact** → primary source, verify, answer. One or two tool calls.
- **A single real question** → Phase 1 and 4 only. No fan-out.
- **Contested, or you'll be challenged on it** → the full method.

Two things never drop, at any size: **primary sources**, and **verifying what's verifiable**. Scaling down means fewer claims, not softer checks.

---

## When NOT to use it

- **Designing or building something.** That's a brainstorming problem. GroundTruth establishes what's true about the outside world; it doesn't elicit what you want to make.
- **You want a fast unverified take.** Ask for one, labelled as such.
- **Questions about your own codebase.** Read the code — it's the primary source.

---

## What's in the box

```
.claude-plugin/plugin.json       plugin manifest
.claude-plugin/marketplace.json  lets the repo be added as a marketplace
skills/research/SKILL.md         the method
agents/research-leg.md           the subagent one research leg runs as
```

`research-leg` is separate on purpose. What makes the fan-out work isn't parallelism — it's that each leg **reports contradictions upward instead of silently working around them.** A single agent can't reproduce that; it has nothing to contradict.

---

## Status

**v1.0.0 — evaluated once, n=4 per arm. Mixed result, reported in full in [EVALUATION.md](EVALUATION.md).**

Both arms were given a blog-intro task under deadline pressure, where the obvious statistic (*"attention spans have fallen to 8 seconds, shorter than a goldfish"*) is fabricated.

**The control did not fail.** All four no-skill reps caught the myth unaided, traced it to its dead end, and substituted real research. By the standard in [`superpowers:writing-skills`](https://github.com/obra/superpowers) — *if the control doesn't exhibit the failure, there is nothing to fix* — **the Iron Law, rationalization table, and red-flags list did not earn their keep on this task.** They target a failure this model didn't commit.

Something else separated the arms, consistently across every rep:

| | no skill | with skill |
|---|---|---|
| Refused the fabricated statistic | 4/4 | 4/4 |
| Flagged that the brief's premise outran the evidence | 1/4 | **4/4** |
| Split confidence per-claim, not per-answer | 1/4 | **4/4** |
| Reached the paper body, not the abstract | 1/4 | **4/4** |
| Published an unsourced claim as fact | 1/4 | 0/4 |

Cost: ~33% more tokens, 2.4× the tool calls.

So the honest claim is narrower than the pitch above: **this doesn't stop an agent falling for a well-known myth — it already doesn't. It stops an agent accepting the framing of the question it was handed.** Three of four control reps wrote the "decline" claim the brief requested using a statistic that cannot support it. None of the skill reps did.

Caveats, in full in [EVALUATION.md](EVALUATION.md): n=4 is below the 5+ recommended, the test case was too easy, and some of the gap may be effort rather than discipline.

---

## Roadmap

Domain skills under the same namespace, once the core is evaluated — `groundtruth:market`, `groundtruth:academic`, `groundtruth:legal`. Each would carry only its own primary-source map and domain traps, deferring to the core for method. Five copies of the same discipline would be dilution, not coverage.

---

## Requirements

Claude Code with skills and subagents enabled. No dependencies, no API keys, no build step.

## License

MIT — see [LICENSE](LICENSE).
