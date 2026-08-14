---
name: research
description: "Use when a claim, number, recommendation, or summary is about to be stated as fact - and when researching a question, technology, market, paper, regulation, dataset, or someone else's brief. Also use when tempted to write 'studies show', 'widely regarded as', 'it is generally accepted', or any figure not traced to its origin."
---

# Research

Optimize for **being right**, not for looking thorough.

The failure this skill exists to prevent is not laziness. It is a competent agent, under time pressure, accepting a plausible secondary source, hedging the language slightly, and shipping a claim it never checked. The output reads well and collapses when someone who knows the field asks *"how do you know?"*

## The Iron Law

```
NO CLAIM WITHOUT A TRACEABLE SOURCE OR A TEST YOU RAN
```

Applies to numbers, comparisons, capabilities, causes, and recommendations.

**Violating the letter of this is violating the spirit of it.** The three ways it gets violated while feeling compliant:

- **Hedging is not verifying.** "Reportedly", "appears to", "is said to be" converts an unchecked claim into a claim you have now published with a disclaimer. Either trace it or cut it.
- **Attribution is not verification.** "According to X" is only verified if you read X. Citing a source you found quoted in another source is citing the quoter.
- **Volume is not evidence.** Ten searches that all surface the same summary is one source, read ten times.

## Red Flags — STOP, you are about to ship an unverified claim

- You are writing "studies show", "research suggests", "widely regarded as", "it is generally accepted", "best practice is"
- You are about to state a number you did not trace to the table it came from
- You are summarizing a paper you have only seen described
- You reached for a hedge word to make a claim safe to state
- You are about to write "should", "is faster", "is better" without a head-to-head
- The tab you actually read is a blog post, and the citation you are writing is the paper it cites
- You thought "this is common knowledge" or "I already know this"
- Time pressure just made a shortcut feel reasonable

**All of these mean: trace it to origin, test it, or cut the claim.**

## Rationalizations

| Excuse | Reality |
|---|---|
| "The summary is probably accurate" | Probably is the whole problem. Summaries drop the conditions under which the finding holds. |
| "Multiple sources agree" | Ten sources agreeing usually means nine copied one. Agreement is evidence about belief, not truth. |
| "This is common knowledge" | Common knowledge is where wrong numbers live longest — nobody rechecks it. |
| "I already know this" | You know the claim. You do not know the version, scope, or year it was true for. |
| "The paper is paywalled" | Find the preprint, the author's copy, or a citing review. Or say it is paywalled. Don't quietly substitute a summary. |
| "The user needs this fast" | Then give them a smaller verified answer. A fast wrong answer costs more than a slow one. |
| "It's a minor claim" | Minor claims are load-bearing more often than they look, and they are cheap to check. |
| "I'll mark it as uncertain" | Marking uncertainty is not a substitute for resolving it when resolving is possible. |
| "I searched a lot" | Searching is not verifying. What did you *open*? |
| "It's the top result / most upvoted" | Ranking measures popularity, not correctness. |
| "No time to run it" | Running it is usually 60 seconds and settles what an hour of reading cannot. |

## The method

### Phase 0 — What is actually being asked

The real question (often narrower or broader than what was typed), the decision it serves, the depth needed, and **who will push back on the answer**. Write for that person. Infer and state rather than interrogating.

### Phase 1 — Ground truth, from primary sources, before any fan-out

Never delegate the base layer. Never build it from secondary material.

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

Produce a **verified-facts table**: exact figures, ranges, definitions, versions, dates. Quote verbatim where wording carries weight. **Then write what you could not establish** — that list ships with the answer.

Three patterns that repeatedly turn out to be the entire answer:

1. **Generic advice about a topic is usually written for a different configuration of that topic.** The guide assumes a setup that isn't yours; the benchmark ran on hardware you don't have; the regulation has an exemption that applies to you. The mismatch is often where all the value is.
2. **A number everyone quotes is often from a different study than the one at hand.** Trace to the exact table, configuration, population, year.
3. **Consensus is evidence about belief, not truth.** Find the origin.

**When fetching fails, route around it — never silently downgrade to a weaker source.** JS-rendered pages return empty (try the API or a mirror). arXiv PDFs need `ar5iv.labs.arxiv.org/html/<id>`. Other PDFs extract via PyMuPDF (`import fitz`) in Bash. Publisher 403s mean find the preprint. Paywalls get named as paywalls.

### Phase 2 — Fan out on disjoint questions

Only once the base layer exists. Dispatch `research-leg` subagents.

- **3–5 legs.** Beyond that, reconciliation costs more than parallelism saves.
- **Disjoint questions**, not disjoint keywords. Each answerable without the others.
- **One output file per leg, owned exclusively.** Absolute paths. Never two agents on one file.
- **Every leg receives the Phase 1 facts table** and must flag any contradiction with it.
- **Compact returns** — long work to their file, ≤400 words back.

Leg shapes: the established position · the contested question (strongest evidence on *both* sides) · the mechanics · the dissent (what would have to be true for the mainstream view to be wrong) · second-order effects.

Launch in one message so they run concurrently.

### Phase 3 — Reconcile; contradictions are the product

When a leg contradicts the base layer, **chase it to a primary source.** Don't average. Don't keep the version already written.

- **Propagate the correction to everything downstream** — code, recommendations, conclusions. An unpropagated correction is worse than none: it makes the output internally inconsistent.
- **Say that you checked, and how.** The verification step is itself part of the answer's credibility.
- **Kill your own flattering claims.** Evidence undercutting something you already asserted means correcting it, not defending it.
- **Never pick the flattering denominator.** If a statistic looks strong one way and weak another, report both and say which is meaningful.
- **Escalate what you genuinely couldn't resolve**, marked clearly.

### Phase 4 — Verify what's verifiable

| Claim type | Check |
|---|---|
| Runnable | Run it. Install, import, execute, check the version on the real platform. |
| Numeric | Recompute independently. Repeated numbers get repeated wrong. |
| Single-sourced | Find a genuinely independent second source — not one citing the first. |
| Consensus | Actively hunt the strongest disconfirming case. |
| Comparative | Find or run the head-to-head. An asserted comparison is a guess. |
| Unverifiable | Say so, and say what evidence would settle it. |

**When your own check fails, publish the failure.** *"We tested the obvious approach and it made things worse, here are the numbers"* is stronger than the approach having worked.

### Phase 5 — Deliver in the right shape

Chat answer · brief (one file) · report (several) · kit (directory with working code). Smallest shape that carries the answer.

- **Lead with the answer**, then evidence. Never bury the conclusion.
- **Tag every load-bearing claim**: verified against a named source / inferred / your own reasoning. Never let inference sit unmarked beside a citation.
- **Every number carries source and scope** — which study, configuration, version, year.
- **Include what you couldn't establish**, in the deliverable itself.
- **Include what sounds right and isn't** — attractive claims you checked and rejected, with what killed each. Usually the most valuable section.
- **If it will be presented or defended, write the plain-language "what is this actually?" explainer before the tactics.** It is the easiest section to skip when the details are interesting, and skipping it is the most common way this fails the reader.

## Scaling down

Reaching for this is cheap. It is not a ritual.

- **A settled fact** → primary source, verify, answer. One or two tool calls.
- **A single real question** → Phase 1 and 4 only. No fan-out.
- **Contested, or you'll be challenged on it** → the full method.

**Two things never drop, at any size: primary sources, and verifying what's verifiable.** Scaling down means fewer claims, not softer checks.

## When NOT to use this

- **Designing or building something** — that's a brainstorming/planning problem. This skill establishes what's true about the outside world; it does not elicit what you want to make. Using it to decide *what to build* wastes effort on the wrong question.
- **The user explicitly wants your unverified opinion or a fast rough take** — give it, labelled as such.
- **Purely internal questions about the current codebase** — read the code. It is the primary source.
