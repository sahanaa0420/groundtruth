---
name: research
description: "Use whenever the user wants something researched properly - a question, a claim, a technology, a market, a person's work, a decision, a paper, a domain they're new to, or a brief someone handed them. Establishes ground truth from primary sources, fans out in parallel on disjoint questions, chases contradictions, verifies what can be verified, and delivers in whatever shape fits. Trigger: /research"
---

# Research

Answer so the answer holds up when someone who knows the field asks "how do you know?"

The method is not "search a lot." It is: **primary sources before anything else, fan out on disjoint questions, treat contradictions as the highest-value output, verify what can be verified, and separate what's established from what's inferred.**

Works at any size. Most of what follows scales down — see the last section.

---

## Phase 0 — What is actually being asked

Get these on the record before searching. If the user's message doesn't answer one, infer it and say so — don't interrogate.

| | |
|---|---|
| **The real question** | Often narrower or broader than what was typed. Restate it. |
| **The decision it serves** | What changes because of the answer? If nothing, adjust depth accordingly. |
| **Depth** | A settled fact, a survey of a field, or a defensible position on something contested? |
| **Audience** | Just them, or something they'll present, ship, or be challenged on? Write for whoever will push back. |
| **Output shape** | Chat answer / brief / report / kit with working code. Pick one, say which. |

State it back in a few lines and move.

---

## Phase 1 — Ground truth, alone, from primary sources

**Do this yourself. Never delegate the base layer, and never build it from secondary material.**

| Researching | Primary source | Not |
|---|---|---|
| a scientific claim | the paper, its methods and data sections | the press release, the news writeup |
| a library or tool | source repo, release notes, issue tracker | README claims, tutorials |
| a product or vendor | their own docs and pricing, plus an independent test | comparison blogs |
| a company or market | filings, annual reports, regulator databases | analyst summaries |
| a law or regulation | the statute text, official guidance | legal-blog explainers |
| a standard or protocol | the RFC / spec | implementation guides |
| a dataset | datasheet, originating paper, authors' own notebooks | tutorials built on it |
| a historical or news claim | contemporaneous records | later retellings |
| someone's stated view | their own words, in full context | quotes inside articles |
| a benchmark number | the exact table, exact configuration | leaderboards, aggregators |

Extract a **verified-facts table**: exact figures, ranges, definitions, versions, dates. Quote verbatim where wording carries weight.

**Then write down what you could not establish.** That list ships with the answer.

Three patterns that repeatedly turn out to be the whole thing:

1. **Generic advice about a topic is usually written for a different configuration of that topic.** The guide assumes a setup that isn't yours; the benchmark ran on hardware you don't have; the regulation has an exemption that applies to you. Check the specific instance against the general claim — the mismatch is often where all the value is.
2. **A number everyone quotes is often from a different study than the one at hand.** Trace headline figures to the exact table, exact configuration, exact population before repeating them.
3. **Consensus is evidence about belief, not about truth.** Ten sources agreeing usually means nine copied one. Find the origin.

### When fetching fails

Route around it, don't quietly downgrade to a weaker source:

- **JS-rendered pages** return empty — try the API, a mirror, a cached view, or ask the user to paste
- **arXiv PDFs** return binary — use `ar5iv.labs.arxiv.org/html/<id>`
- **Other PDFs** — extract text with PyMuPDF (`import fitz`) via Bash, or `pdftotext`
- **Publisher 403s** — find the preprint, author's copy, or a citing review
- **Paywalls** — say plainly what's behind one rather than substituting a summary of it

---

## Phase 2 — Fan out on disjoint questions

Only once the base layer exists. Use the `research-leg` agent type.

- **3–5 legs.** Beyond that, reconciliation costs more than parallelism saves.
- **Disjoint questions**, not disjoint keywords. Each answerable without the others.
- **One output file per leg, owned exclusively.** Never two agents on one file. Absolute paths.
- **Every leg gets the Phase 1 facts table** and must flag it if their findings contradict it.
- **Compact returns** — long work goes in their file, ≤400 words comes back. Your context is needed for reconciliation.

Leg shapes that work, pick what fits:

- **The established position** — what's actually known, by whom, how well supported
- **The contested question** — whichever assumption is most likely wrong; this leg's job is the strongest evidence on *both* sides
- **The mechanics** — how it actually works, concretely, in practice
- **The dissent** — who disagrees and why; what would have to be true for the mainstream view to be wrong
- **Second-order effects** — costs, failure modes, who bears the downside, what happens at scale

Launch them in one message so they run concurrently.

---

## Phase 3 — Reconcile. Contradictions are the product.

When a leg contradicts your base layer, **chase it to a primary source.** Don't average the two. Don't keep the version you already wrote up.

- **Propagate the correction everywhere downstream** — including any code, recommendation, or conclusion built on the old version. A correction that isn't propagated is worse than none, because it makes the output internally inconsistent.
- **Say that you checked, and how.** The verification step is itself part of the answer's credibility.
- **Kill your own flattering claims.** If evidence undercuts something you'd already asserted, correct it and keep the smaller honest version. The value here is being right, not being impressive.
- **Never pick the flattering denominator.** If a statistic looks strong one way and weak another, report both and say which is meaningful and why.
- **Escalate what you genuinely couldn't resolve**, marked clearly. Don't paper over it.

---

## Phase 4 — Verify what can be verified

Not everything is testable. Everything testable gets tested.

- **Runnable** → run it. Install the thing, import it, execute the example, check the version on the actual platform. Report what you tested against.
- **Numeric** → recompute it. Check the magnitude independently. Numbers that get repeated often get repeated wrong.
- **Single-sourced** → find a genuinely independent second source, not one citing the first.
- **Consensus** → actively hunt the strongest disconfirming case. If you can't find one after real effort, that's meaningful and worth saying.
- **Comparative** ("X is better than Y") → find or run the head-to-head. An asserted comparison is a guess.
- **Unverifiable** → say so explicitly, and say what evidence would settle it.

**When your own check fails, publish the failure.** "We tested the obvious thing and it made matters worse, here are the numbers" is stronger than the thing having worked.

---

## Phase 5 — Deliver in the right shape

Pick the smallest shape that carries the answer.

- **Chat answer** — a settled question. Answer, sourcing, what's uncertain. No files.
- **Brief** — one file. A decision, a comparison, a position. Bottom line first, then evidence, then what would change it.
- **Report** — a few files. A field, a landscape, a body of literature. Overview + sections + raw leg output.
- **Kit** — a directory, when the user needs to *do* the thing, not just know it. Overview, reference, step-by-step, working tested code, raw research.

Whatever the shape:

- **Lead with the answer**, then the evidence. Never make them read to the end for the conclusion.
- **Tag every load-bearing claim**: verified against a named primary source / inferred / your own reasoning. Never let inference sit unmarked beside a citation.
- **Every number carries its source and scope** — which study, which configuration, which version, which year.
- **Include what you couldn't establish** and why.
- **Include what sounds right and isn't** — attractive claims you checked and rejected, with the evidence that killed each. This is usually the most valuable section.
- **If the output will be presented or defended, write the explainer first**: what the thing actually *is*, in plain language, before any tactics or detail. It is the easiest section to skip when the details are interesting, and skipping it is the most common way this fails the user.

---

## Standing honesty rules

These override any pull toward a stronger-looking answer.

- Distinguish *verified* from *inferred* from *plausible* on every claim that matters. Volume of research is not evidence.
- Report what you couldn't verify in the deliverable itself, not just in passing.
- A subagent finding you wrong is the fan-out working. Route the correction through; don't defend the earlier version.
- Parallel agents share my blind spots. Their agreement is weak evidence; a primary source is strong evidence.
- If the honest answer is "this is genuinely unsettled", "the obvious approach is fine", or "this can't be established from available sources" — say that. An overclaimed answer fails at exactly the moment it's relied on.

---

## Scaling down

Most questions don't need five phases. Match effort to the question:

- **A settled fact** → primary source, verify, answer. One or two tool calls.
- **A single real question** → Phase 1 and 4 only. No fan-out.
- **Contested, or the user will be challenged on it** → the full thing.

Say in one line when you're scaling down. The two parts that never drop, at any size: **primary sources**, and **verifying what's verifiable**.
