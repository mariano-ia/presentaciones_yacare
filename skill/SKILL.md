# Yacare Deck — Presentation Generator

## Skill Purpose
Generate branded HTML presentations using the Yacare design system. Takes user-provided content (text, data, images) and produces a self-contained HTML file that works on desktop and mobile, with an embedded Q&A chat assistant.

## When to Use
- User asks to create a presentation, deck, proposal, or pitch
- User says "haceme una presentacion", "arma un deck", "preparame una propuesta"
- User provides content and asks to turn it into slides
- Triggered by `/deck` or `/deck <description>`

## Reference Implementation
`~/.claude/skills/deck/template.html`
This is the canonical reference. Always read this file before creating a new deck to copy the exact architecture, CSS, and JS patterns.

## Output Location
Save generated decks to: `./public/decks/<name>.html` (relative to the current project root).
Use a descriptive kebab-case name (e.g., `propuesta-acme-2026.html`, `pitch-fintech-app.html`).
If `./public/decks/` does not exist, create it.

## Tech Stack (NO Reveal.js)
- **Pure HTML/CSS/JS** (no frameworks, no Reveal.js)
- **CSS scroll-snap** for full-viewport slides on both desktop and mobile
- **Google Fonts**: Antonio + Figtree
- **Lucide Icons** from CDN
- **IntersectionObserver** for slide entry animations
- **Vanilla JS** for keyboard navigation, slide counter, chat
- Single self-contained HTML file, no build step

## How to Execute

### Step 1: Understand the Content
Ask the user (or use provided info) to determine:
- **Type**: Proposal, pitch, case study, budget, general presentation
- **Client name** (if applicable)
- **Sections needed**: Which slide types to include
- **Content**: Text, data, pricing, team members, timeline, etc.

### Step 2: Copy and Adapt
1. Read the reference implementation (`~/.claude/skills/deck/template.html`)
2. Copy it to a new file with a descriptive name in `./public/decks/`
3. Replace slide content with the user's information
4. Remove slide types that aren't needed
5. Reorder slides as needed
6. Update `<title>` tag
7. Update the chat Q&A database with entries relevant to the new content
8. Update slide count in the counter JS

### Step 3: Available Slide Types

| # | Type | CSS class | Use for |
|---|------|-----------|---------|
| 1 | **Cover** | `.slide--cover` | Logo, headline, client logo, date |
| 2 | **Section Divider** | centered h2 + section-num | Separating major sections |
| 3 | **About** | `.split` + stat cards | Company intro with stats |
| 4 | **Content + Image** | `.split` + img-placeholder | Concept explanation with visual |
| 5 | **Bullet Points** | `.icon-list` | Features, services, deliverables |
| 6 | **Big Stats** | `.grid-4` + `.stat-number` | Key metrics |
| 7 | **Bento Grid** | `.grid-2x2` + `.card` | Services/features in cards |
| 8 | **Process/Timeline** | `.steps` | Step-by-step methodology |
| 9 | **Case Study** | img + `.grid-3` cards | Portfolio, results |
| 10 | **Quote** | `.quote-text` | Testimonial, key statement |
| 11 | **Comparison** | `.split` columns | Us vs them, before/after |
| 12 | **Pricing** | `.card` + `.price` | Budget, packages, investment |
| 13 | **Team** | `.grid-4` + `.avatar` | Project team members |
| 14 | **CTA / Next Steps** | `.split` + `.checklist` | Action items, timeline |
| 15 | **Thank You** | centered, contact info | Closing slide |
| 16 | **Chat** | `#chat-container` | Q&A assistant (always last) |

### Step 4: Design Rules (STRICT)
These are non-negotiable.

**Text colors, ONLY these three:**
- `#ffffff` (--text-primary): headings, strong text
- `#888888` (--text-secondary): body text, descriptions, stat numbers
- `#555555` (--text-muted): labels, captions, icons

**NO colored text.** No purple, green, magenta, or any other color on text. Ever.

**Headings:**
- `.shimmer-text`: animated `linear-gradient(to right, #999 0%, #fff 50%, #999 100%)` with `background-size: 200% auto` and `animation: shine 6s linear infinite`
- NO other gradient on text. No white-to-magenta, no purple, no lime.
- Only apply shimmer to primary headings (cover, section titles). Not every h2.

**Decorative accents (NOT text):**
- `.card--accent-1` through `.card--accent-4`: 2px gradient top-border on cards
- `.blob--purple` / `.blob--magenta`: blurred background blobs (cover + thanks only)

**Typography:**
- Antonio (display font): all headings, uppercase, letter-spacing -0.04em, line-height 1.1
- Figtree (body font): all body text
- Stat numbers: Antonio at #888888 (plain, no gradient)
- Card titles: minimum 1.15rem
- Card body text: minimum 0.95rem
- Step titles: 1.15rem
- Step descriptions: 0.85rem in #888
- Never use #555 for body text that needs to be readable

**Copy rules:**
- **NO DASHES/HYPHENS** (em dash, en dash, or hyphen as separator) in any text content. Use commas, periods, parentheses, colons, or semicolons instead.

**Cards:**
- Background: `rgba(255,255,255,0.02)` with `border: 1px solid rgba(255,255,255,0.08)`
- Border-radius: 24px (large) or 16px (small/card--sm)
- No colored backgrounds, no colored borders

**Contact info:**
- Email: contact@yacare.io (NOT hola@yacare.io)
- Web: yacare.io
- No LinkedIn or social links in presentations

### Step 5: Chat Q&A Assistant
Every deck includes a chat slide as the last slide. The chat uses a local Q&A engine (no API dependency).

**How to build the Q&A:**
1. Extract every factual claim from the proposal (price, timeline, deliverables, process, exclusions, etc.)
2. Create a `QA_ENTRIES` array with `{ keywords: [...], answer: '...' }` objects
3. Include conversational entries: greetings (hola, buenas), thanks (gracias, genial), goodbye (chau), summary request (resumime), help (que puedo preguntar)
4. Include 6 suggestion chips (`.chat-chip` buttons) with the most common questions
5. Set `FALLBACK_ANSWER` to a friendly message suggesting to contact contact@yacare.io
6. Match threshold: `bestScore >= 2`

**Chat has NO initial greeting message.** It starts with only the suggestion chips visible.

### Step 6: Responsive Behavior
The architecture handles responsive natively via CSS:

**Desktop (>768px):**
- `.deck` container: `height: 100vh; scroll-snap-type: y mandatory`
- Each `.slide`: `min-height: 100vh; scroll-snap-align: start`
- Keyboard navigation (arrows, space, pageup/pagedown)
- Slide counter bottom-right
- Entry animations via IntersectionObserver

**Mobile (<=768px):**
- Same scroll-snap (page-by-page scrolling)
- Each slide: `min-height: 100vh; scroll-snap-stop: always`
- Grids collapse: `.split` to 1 column, `.grid-2x2`/`.grid-3` to 1 column, `.grid-4` to 2 columns
- `.steps` go vertical (flex-direction: column)
- Smaller fonts, reduced padding
- Slide counter hidden
- Animations disabled

**Scroll hint:** Animated "Desliza" + chevron-down on the cover slide, auto-hides after first scroll.

### Step 7: Toolbar
Fixed top-right toolbar with two buttons:
- **PDF**: triggers `window.print()` (via `?print-pdf` reload)
- **Dudas**: scrolls to/navigates to the chat slide

### Step 8: Deliver
1. Write the HTML file to `./public/decks/<name>.html`
2. Open it in the browser: `open <path>`
3. Tell the user the file path
4. If the user asks to deploy, commit and push

### Step 9: Logo
The template references `../logo_yacare.svg` for the logo. If your project doesn't have it at `./public/logo_yacare.svg`, copy it from `~/.claude/skills/deck/logo_yacare.svg`.

## Example Invocations

```
/deck Propuesta de rediseno web para Acme Corp
/deck Pitch de producto para inversores
/deck Presupuesto de automatizacion con n8n para cliente retail
```

## Notes
- NO Reveal.js. Pure HTML/CSS/JS with scroll-snap.
- Lucide icons from CDN (use any icon name from lucide.dev)
- Print CSS hides grain, blobs, toolbar, counter, chat
- The reference implementation (`~/.claude/skills/deck/template.html`) is always the source of truth for architecture and patterns
