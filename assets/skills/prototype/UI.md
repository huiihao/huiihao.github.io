# UI Prototype

Generate **several radically different UI variations** on a single route, switchable from a floating bottom bar. The user flips between variants in the browser, picks one (or steals bits from each), then throws the rest away.

If the question is about logic/state rather than what something looks like — wrong branch. Use [LOGIC.md](LOGIC.md).

## Two sub-shapes — strongly prefer sub-shape A

### Sub-shape A — adjustment to an existing page (preferred)

The route already exists. Variants are rendered **on the same route**, gated by a `?variant=` URL search param. The existing data fetching, params, and auth all stay — only the rendering swaps.

### Sub-shape B — a new page (last resort)

Create a **throwaway route** following whatever routing convention the project already uses. Same `?variant=` pattern.

## Process

### 1. State the question and pick N

Default to **3 variants**. More than 5 stops being radically different and starts being noise — cap there.

### 2. Generate radically different variants

Variants must be **structurally different** — different layout, different information hierarchy, different primary affordance, not just different colours.

### 3. Wire them together

Create a single switcher component on the route, gated by `?variant=` URL search param. The switcher is a small fixed-position bar at the bottom-centre with left/right arrows to cycle variants. Keyboard: `←` and `→` arrow keys also cycle. Hidden in production builds.

### 4. Capture the answer and clean up

Once a variant has won, delete the losing variants and the switcher; fold the winner into the existing page (sub-shape A) or promote to a real route (sub-shape B).

## Anti-patterns

- **Variants that differ only in colour or copy.** That's a tweak, not a prototype.
- **Sharing too much code between variants.** Each variant should be free to throw out the layout.
- **Wiring variants to real mutations.** Point at stubs — the question is "what should this look like".
- **Promoting the prototype directly to production.** Rewrite it properly when you fold it in.
