# Glossary — Building Great Skills

The domain model for what makes a skill great. A skill exists to wrangle determinism out of a stochastic system; the root virtue is **Predictability**, and every term below is a lever on it. This is the disclosed reference for [`writing-great-skills`](SKILL.md).

## Predictability

The degree to which a skill makes the agent behave the same _way_ on every run — the same process, not the same output. The root virtue every other term serves — cost and maintainability are symptoms of it, not rivals.

## Invocation

How a skill is reached — and the two loads you pay for the choice.

### Model-Invoked

A skill that keeps its **description** field, so the agent can see it and fire it autonomously — and the human can still type its name. Pays a permanent **context load** on every turn in exchange for discoverability. Reachable by other skills.

### User-Invoked

A skill with its **description** stripped — invisible to the agent and reachable only by the human typing its name. Trades agent-discoverability for zero **context load**.

### Description

The skill's machine-readable trigger. Its presence IS the invocation axis: keep it and the skill is model-invoked; delete it and the skill is user-invoked. The source of a model-invoked skill's **context load**.

### Context Pointer

A reference held in the agent's context that names some out-of-context material and encodes the condition for reaching it. Its wording, not the target, decides _when_ the agent reaches — and _how reliably_.

### Context Load

The cost a **model-invoked** skill imposes on the agent's context window — its **description**, always loaded, spending both tokens and attention.

### Cognitive Load

The cost a **user-invoked** skill imposes on the human — what they must hold in their head: which skills exist and when to reach for each. The cure is a **router skill**.

### Router Skill

A **user-invoked** skill whose job is to point at your other user-invoked skills — naming each and when to reach for it.

### Granularity

How finely you divide skills. Finer division spends one of the two loads: more model-invoked skills spend context load; more user-invoked skills spend cognitive load.

## Information Hierarchy

How a skill's content is arranged, ranked by how immediately the agent needs it:

1. **Steps** — in-file, primary
2. **Reference**, in-file — secondary
3. **Reference**, disclosed — behind a **context pointer**

### Steps

The ordered actions the agent performs. Every step ends on a **completion criterion**.

### Reference

Material the agent refers to on demand — definitions, facts, parameters, examples. The prime candidate for **progressive disclosure**.

### External Reference

**Reference** that lives outside the skill system — a plain file, no **description**, no **steps**, not invocable — that any skill can point at.

### Progressive Disclosure

Moving **reference** down the ladder — out of SKILL.md and behind a **context pointer** — so the top stays legible. Licensed by **branching**: disclose what only some branches need.

### Co-location

Keeping the material an agent needs at once in one place — a concept's definition, rules, and caveats under a single heading.

## Steering

The levers that shape the agent's runtime behaviour toward **Predictability**.

### Branch

A distinct way a skill can be invoked — a case the skill handles — so different runs take different paths through it.

### Leading Word

A compact concept already living in the model's pretraining, that the agent thinks with while running the skill (e.g. _lesson_, _fog of war_, _tracer bullets_). Repeated as a token, it accumulates a distributed definition and anchors a whole region of behaviour.

### Completion Criterion

The condition that tells the agent a unit of work is done. Its **clarity** resists **premature completion**; its **demand** sets **legwork**.

### Legwork

The work an agent does behind the scenes within a single step — reading files, exploring the codebase, making changes. Raised by a **leading word** or a demanding **completion criterion**.

### Post-Completion Steps

The **steps** that follow the current step. Visible, they pull the agent forward into **premature completion**; the defence is to hide them by splitting the sequence.

## Failure Modes

### Premature Completion

Ending the current step before it is genuinely done, because the agent's attention slips to being done. Cured by sharpening the **completion criterion** or hiding **post-completion steps**.

### Duplication

The same meaning in more than one place. Costs maintenance and tokens. The accidental inverse of a **leading word**, which raises attention on purpose by repeating a token, never the meaning.

### Sediment

Layers of old content that settle in a skill and are never cleared. The slow erosion of **relevance**.

### Sprawl

A skill simply too long — even when every line is live and unique. Cured by the **information hierarchy**: push reference down, split by branch.

### No-Op

An instruction that changes nothing because the model already does it by default. The test: does a line change behaviour versus the default?
