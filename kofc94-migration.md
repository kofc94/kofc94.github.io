# Lexington KofC Council 94 — GoDaddy/WordPress → GitHub Pages Migration

Tracking doc for migrating **lexingtonkofc.org** (WordPress on GoDaddy) to **kofc94.github.io** (Jekyll on GitHub Pages).

Last updated: 2026-09-11

---

## 1. Goal

Replicate the content *and* layout of the live WordPress site in Jekyll, then cut over DNS. Per direction from the site owner: **layout fidelity is the priority** — "we can always add the content later, if the layout is good." The new site should look and feel like the current one, not like a generic Jekyll theme with the old text dropped in.

## 2. Site audit — what's live today

Live site: `https://lexingtonkofc.org` (WordPress, theme by GoingClear Interactive, footer copyright says "© 2014" but content has been edited since — e.g. a 2025 event and a "2026" scholarship deadline are live).

### Visual layout (this is what we're matching)
- **Top utility bar**: dark navy strip above the main nav with "IN SERVICE TO ONE. IN SERVICE TO ALL." tagline + external links (Supreme Council, State Council).
- **Main nav bar**: navy background, logo + wordmark at left, horizontal nav links (Donate, Our Halls, About, News & Events, Contact Us, Members) at right, divided by thin vertical rules.
- **Hero**: full-bleed photo of 177 Bedford Street with no text overlay on the homepage (interior pages show a translucent navy overlay with a page title in the same spot).
- **Three-panel feature row**: dark photo cards, each with a solid red/rust label banner ("RENT A HALL", "BECOME A KNIGHT OR ASSOCIATE MEMBER", "HISTORIC LEXINGTON") and a "Read More…" link, on a navy background band.
- **Chevron divider**: a small downward-pointing navy chevron between the feature band and the white content area.
- **Two-column intro block**: "THE KNIGHTS OF COLUMBUS" large heading on the left, a vertical red accent bar, body copy on the right.
- **Footer**: navy nav bar (same links as header) + a dark gray copyright bar.
- **Interior pages**: same header/footer chrome, page title over a shorter hero strip, then a simple white content area (mostly single or two-column text, image galleries as plain image grids).
- **Color palette (approx.)**: navy `#1b2a52`-ish, rust/red accent `#b6432c`-ish, white content background, dark gray footer band, small-caps display headings.

### Content inventory by page

| Page | WP URL | Current Jekyll equivalent | Gap |
|---|---|---|---|
| Home | `/` | `docs/index.markdown` | Content close; layout not close (generic MM splash/feature_row, gray theme) |
| Our Halls (index) | `/our-halls/` | `docs/_pages/halls.md` | Jekyll has no intro copy; WP has "Heritage Hall And Lantern Lounge Are Available…" intro line |
| Heritage Hall | `/heritage-hall/` | `docs/_halls/heritage-hall.md` | WP has a contact-form-7 rental inquiry form + "Book Heritage Hall" button + **~10+ gallery photos** (Jekyll has 5) |
| Lantern Lounge | `/lantern-lounge/` | `docs/_halls/lantern-lounge.md` | WP has a rental inquiry form + "Book Lantern Lounge" button + **~8+ gallery photos** (Jekyll has 1 hero image, no gallery) |
| About | `/about/` | `docs/about.markdown` | WP has ~4x the copy: Order history/Fr. McGivney paragraph, mission paragraph, and a second "Historic Lexington, MA" section with the Battle Green marker photo. Jekyll version is a 3-sentence summary only |
| Membership | `/associate-membership/` | `docs/join.markdown` | WP adds "Who are the Knights?" + "Membership Benefits" sections and an embedded PDF viewer for the 2022 Associate Membership Application. Also a "Download" link for "Membership Document-100" |
| **Members** (public page, not login-gated) | `/memberline/` | **missing entirely** | Full page: Fraternal vs. Associate membership comparison, dues ($40/$20), external links (KofC FAQ, membership video, kofc.org/join, Associate PDF), "Pay Member Dues" (Zeffy), member-suggestion Google Form |
| News & Events | `/news-events/` | `docs/_pages/news.md` (empty shell over post collection) | WP page is hand-maintained flyers/announcements (scholarship deadline, "K'Night at the Races" fundraiser), not a real blog loop. Jekyll's `_posts` approach is actually *better* long-term but needs current content |
| Contact Us | `/contact-us/` | `docs/_pages/contact.md` | WP has **phone numbers** (781-862-8054 main/function line, 781-862-8044 Lantern Lounge) and a hall-rental booking link (`heritagehall-rent.org`) — none of this is in Jekyll's version |
| Donate | `/donate/` | `docs/_pages/donate.markdown` | Content already matches closely (Jekyll is current) |

### External integrations found on the live site (need to preserve/verify)
- Donation form: `https://www.zeffy.com/en-US/donation-form/b172d2ea-91be-4358-b32e-7286e9a392d7` (already in Jekyll donate page)
- Dues payment: `https://www.zeffy.com/ticketing/knights-of-columbus-lexington-council-94-dues--2025`
- Hall booking/reservation site: `https://www.heritagehall-rent.org`
- Member suggestion form: Google Form (`docs.google.com/forms/d/e/1FAIpQLSdh4LYh7fJHFIjscFFfeCPzSmntNyJo1_rg7ZvbAvI5v9V8UQ`)
- Associate Membership Application PDF: `/wp-content/uploads/2024/02/2024-Associate-Membership-Application.pdf`
- Fraternal Membership Application: external, `https://www.kofc.org/join` (note: site instructs applicants to enter "94" as preferred council)
- Fraternal Membership FAQ: `kofc.org` FAQ page (external)
- Fraternal Membership Video: YouTube (external)
- Heritage Hall / Lantern Lounge rental inquiry forms: WordPress **Contact Form 7** shortcodes (`[contact-form-7 id="286" ...]`, `id="306"`) — need a replacement, since GitHub Pages is static and can't run PHP form handlers. Candidates: Formspree, Google Forms embed, or simply a `mailto:` / link to the same `heritagehall-rent.org` booking site already used elsewhere on Contact Us.

### Stale/time-sensitive content on the live site (not worth migrating verbatim)
- News & Events page currently shows a "September 13, 2025" fundraiser and a "March 30, 2026" scholarship deadline — both need fresh copy from the council rather than literal replication.

## 3. Theme decision

**Decision: build a small custom Jekyll theme** (own `_layouts`, `_includes`, `_sass`) instead of continuing with `remote_theme: mmistakes/minimal-mistakes`.

Rationale: the WP layout (two-tier nav, dark-overlay/red-label feature cards, chevron divider, vertical-accent-bar text block, matching footer bar) doesn't map onto Minimal Mistakes' actual templates (`splash`/`feature_row` is a generic card grid). Achieving real fidelity would mean overriding nearly every MM include and fighting its SCSS anyway, while still shipping MM's unused CSS/JS (author profiles, related posts, comments, share buttons — all things this brochure site doesn't use). A small custom theme gets exact control with less code. We keep using core Jekyll features already in place (collections for `_halls`, front matter driven pages, `_data/navigation.yml`).

Scope of "custom theme": plain HTML/Liquid layouts + hand-written SCSS, no external theme dependency. Mobile nav toggle hand-built (small, well-understood: ~15 lines of JS + CSS).

## 4. Implementation plan

### Phase 1 — Layout foundation (priority, per site owner direction) — ✅ done 2026-09-11
- [x] Remove `remote_theme: mmistakes/minimal-mistakes` from `_config.yml`; set up plain Jekyll layout chain instead (also dropped the `minimal-mistakes-jekyll` gem from `Gemfile`; added `jekyll-seo-tag`)
- [x] Build `_includes/topbar.html` (tagline + Supreme/State Council links, driven by new `_data/utility_nav.yml`)
- [x] Build `_includes/masthead.html` (logo, wordmark, nav from `_data/navigation.yml`, mobile hamburger toggle via `assets/js/main.js`)
- [x] Build `_includes/footer.html` (nav bar + copyright band)
- [x] Build `_layouts/default.html` (topbar + masthead + content + footer shell) + `_includes/head.html` (meta, Google Fonts, `{% seo %}`, `{% feed_meta %}`)
- [x] Build `_layouts/home.html` (hero, chevron divider, feature-row cards, two-column intro block) matching homepage
- [x] Build `_layouts/page.html` (interior page hero strip with title overlay + content area) for About/Contact/Donate/Membership
- [x] Build `_layouts/hall.html` (hero strip + description + booking button + photo gallery grid) for Heritage Hall / Lantern Lounge
- [x] Build `_layouts/halls-index.html` (hero strip + two-card hall grid) for `/halls/`
- [x] Build `_layouts/post.html` + `_layouts/news.html` for the news/blog list and individual entries
- [x] Port color palette (`_variables.scss`: navy `#1b2a52`, rust `#b0402c`, footer gray `#4a4a4a`), Roboto/Roboto Condensed typography with small-caps headings, into `_sass` partials (`_base`, `_topbar`, `_masthead`, `_hero`, `_features`, `_footer`, `_pages`, `_gallery`)
- [x] Responsive pass: mobile hamburger nav (fixed a stacking-context bug where the dropdown rendered behind the hero image — `.masthead` needed `z-index` on mobile), hero/card/gallery grid stacking verified at 390px width
- [x] Visual QA against side-by-side screenshots of lexingtonkofc.org for every page (home, halls index, Heritage Hall, Lantern Lounge, About, Membership, Contact, Donate, News, News post, 404) — all confirmed rendering correctly via local `bundle exec jekyll serve`; production `bundle exec jekyll build` also verified clean

Front matter schema changes made to support the new layouts (Phase 2 should follow this shape for new content):
- Hero image: `hero: {image: /path.jpg}` front matter key, falls back to `site.hero_image` (177 Bedford St photo) if omitted
- Home page: `feature_row` (list of `{label, text, url}`, optional `image`) + `intro_heading`, body content = intro paragraph
- Halls collection items: `hero.image`, `booking: {label, url}`, `gallery` (list of `{image, alt}`)

### Phase 2 — Content parity
- [ ] Expand About page copy (Order history, mission, Historic Lexington/Battle Green section + marker photo)
- [ ] Expand Membership page (Who are the Knights?, Membership Benefits, Associate Application PDF embed/link)
- [ ] Add new **Members** page (`/members/`): Fraternal vs. Associate comparison, dues info, external links, Pay Dues (Zeffy) button, suggestion form link
- [ ] Add phone numbers + booking link to Contact Us page
- [ ] Add "Our Halls" index intro copy
- [ ] Pull full-resolution gallery photos for Heritage Hall (~10+) and Lantern Lounge (~8+) from the live site or the council, add to `docs/assets/images/`
- [ ] Replace Contact Form 7 rental-inquiry forms with a static-site-compatible alternative (decision needed — see Open Questions)
- [ ] Get current News & Events content from the council (existing WP copy is stale) and publish as `_posts` entries

### Phase 3 — Cutover prep
- [ ] Confirm all external links (Zeffy, heritagehall-rent.org, kofc.org, Google Forms) still valid
- [ ] Add `docs/robots.txt` / sitemap check (Jekyll's `_site` already generates `sitemap.xml`, confirm `jekyll-sitemap` plugin is added if not already covered by `jekyll-feed`)
- [ ] Custom domain setup: add `CNAME` file for `lexingtonkofc.org`, configure DNS (A/ALIAS records or CNAME to `kofc94.github.io`) — **coordinate with whoever manages the GoDaddy DNS**
- [ ] Final side-by-side review with site owner before DNS cutover
- [ ] Post-cutover: verify GoDaddy WordPress hosting can be safely cancelled

## 5. Open questions for the site owner / council

1. **Rental inquiry forms**: Contact Form 7 (PHP) won't work on GitHub Pages. Prefer Formspree, a Google Form embed, or just link to `heritagehall-rent.org` (already used elsewhere)?
2. **Gallery photos**: OK to scrape/reuse the full-resolution images from the current WordPress media library, or do you have originals for Heritage Hall/Lantern Lounge?
3. **News & Events**: who owns writing current copy for upcoming events/fundraisers/scholarship deadlines?
4. **DNS**: who has access to the GoDaddy DNS settings for `lexingtonkofc.org` to point it at GitHub Pages?
5. **Members page**: confirm this should be fully public (as it is today) vs. gated somehow.

## 6a. Fidelity pass (2026-09-11, post-Phase-1 feedback)

Feedback: the first Phase 1 pass looked good but read as a fresh "slick" redesign rather than a continuation of the existing site — a real risk for a membership base wary of change. Response: pulled exact computed styles and theme assets directly off lexingtonkofc.org (via inspecting live computed CSS, not visual guessing) and matched them precisely instead of approximating:

- **Colors corrected to the real values**: navy `#102e6e` (was approximated as `#1b2a52`), rust `#cd2525` (was `#b0402c`), and discovered/added the gold `#f7be22` used for the active/current nav item (we had no equivalent before).
- **Fonts corrected**: the live site uses **Source Sans Pro** (Google Font) for all body copy, nav, and card labels — not the Roboto/Roboto Condensed pairing we'd guessed. Large decorative titles (page hero titles, "About Council 94"-style section headers, the homepage "The Knights of Columbus" intro) use the literal system font stack `Copperplate, "Copperplate Gothic Light", fantasy` — we now use that exact stack rather than inventing a lookalike, so it degrades the same way on non-Mac systems as the original does.
- **Uppercase, not small-caps**: nav links, the topbar, and card labels use real `text-transform: uppercase`, not the small-caps effect we'd used as a stand-in.
- **Reused the original site's actual texture/graphic assets** (downloaded from lexingtonkofc.org's own theme folder, now in `docs/assets/images/`): `quicklink-bg.png` (the dark stucco-texture background on the three homepage feature cards — we'd been using a flat color), `footer-bg.png` (the two-tone navy/gray footer background — we'd been using two flat color bands), and `quicklinks-arrow.png` (the actual chevron graphic between the feature row and the intro section — we'd been hand-building a CSS triangle).
- Single unified header navy color (topbar + main nav are literally the same background color on the real site, just visually separated by a hairline border — we'd been using two different navy shades).

Net effect: the same layout skeleton from Phase 1, now dressed in the original's actual palette, type, and texture assets rather than a modern reinterpretation of them.

## 6b. Hero/banner fix (2026-09-11, follow-up feedback)

Feedback: "the top banner... I think that's the one area that needs the more attention." Investigated the live site's actual hero markup (`.content-slider` / `.slide-inner`) instead of eyeballing it, and found we'd diverged in three concrete ways:

- **Wrong source image.** The original doesn't crop a generic building photo — it uses a purpose-made ultra-wide banner asset, `slide1.png` (1880×450, downloaded into `docs/assets/images/`), specifically shot/cropped for this banner. We'd been using a different, differently-cropped photo (`177bedford.png`). `site.hero_image` and the homepage's `hero.image` now point at `slide1.png`.
- **Wrong height model.** The original banner is a **fixed pixel height** (450px on the homepage, 100px on interior pages) that does not scale with viewport — only the width is fluid. We had the homepage hero sized with `vh` units, which produced a different, viewport-dependent crop than the original ever shows. Rewrote `_hero.scss` to use fixed heights matching the original (with a mobile-only reduction to 220px purely for small-phone usability, since the original theme predates real mobile design).
- **Wrong crop anchor.** The original anchors the homepage image to the top-left (`background-position: 0% 0%`) — which is *why* "HERI[TAGE HALL]" gets cut off at the right edge on the real site — and the interior banner anchors lower (`0px -80px`) to keep the entrance signage in frame at a much shorter height. We were center-cropping. Now use `object-position: left top` (home) and `object-position: left 30%` (interior), which reproduces the same crop, including the original's right-edge truncation of "Heritage Hall."

Net effect: the homepage and interior banners now visually match the original's framing almost exactly, rather than a same-photo-different-crop approximation.

## 6c. Header/nav fix (2026-09-11, follow-up after side-by-side screenshots)

The owner compared screenshots of the header/nav row directly and flagged it as still off (my prior pass had only touched the photo banner below it, not this row). Re-inspected the live site's actual header markup and found several concrete gaps:

- **Tagline font was wrong.** "IN SERVICE TO ONE. IN SERVICE TO ALL." actually renders in the **Copperplate** display font (bold, uppercase, 1px letter-spacing), not the body font — that's why it looked more spaced-out/condensed on the original. Fixed.
- **Utility links were wrongly uppercased.** "Supreme Council" / "State Council" render in normal title case, Source Sans Pro, regular weight — we had them forced uppercase along with the tagline. Fixed by moving `text-transform: uppercase` off the shared `.topbar` rule and onto `.topbar__tagline` only.
- **Missing nav dividers.** The original separates every header/footer nav link with a `border-right: 1px solid white` on each item (30px padding each side) — not a flex `gap`. We had gap-based spacing with no dividers at all, which is why the nav looked visually different even though the link text was correct. Added the border-right dividers (removed on `:last-child`, and swapped for `border-bottom` in the mobile dropdown).
- **Logo box was our own invention.** We'd wrapped the logo in a CSS white box with padding; the original's logo container has no background/padding at all — the white rectangle is baked directly into `logo.png` itself (confirmed: it's a flat RGB PNG, no transparency). Removed the CSS wrapper styling and sized the image closer to the original's chunkier proportions instead.

## 6d. Header structure fix (2026-09-11, "not laid out correctly")

The prior pass fixed fonts/colors/dividers but kept the wrong DOM structure: two independent full-width stacked bars (topbar, then masthead) with a small logo dropped into the second bar. The owner correctly called this out as a layout problem, not a styling one. Re-measured the live site's actual box model and found:

- The logo is **absolutely positioned at a fixed 390×125px, spanning the full height of the entire header block** (both the tagline row and the nav row combined) — not sized to either row individually.
- The tagline+utility-links row and the main-nav row are a **stacked two-row column to the right of the logo**, not separate full-width bars.

Rebuilt accordingly: merged `_includes/topbar.html` into `_includes/masthead.html` as one component (`.masthead__logo` + `.masthead__right` containing `.masthead__top` and `.masthead__nav-row`), removed the old topbar include/partial, and updated `_layouts/default.html` to include only the one merged header. `_sass/_masthead.scss` was rewritten around a flex row (logo | stacked column) instead of two stacked bars.

Hit and fixed one bug along the way: the logo was originally set to `height: 100%` to stretch to match its sibling column — but when the nav wrapped even slightly, the taller column stretched the logo taller too, which (preserving aspect ratio) made the logo *wider*, squeezing the nav column further and making it wrap more — a runaway feedback loop that briefly made the header enormous and broken. Fixed by giving the logo a fixed height instead of a stretched one, matching how the original actually does it (fixed pixel logo box, not a fluid stretch).

## 6. Status log

- **2026-09-11**: Initial audit of lexingtonkofc.org vs. kofc94.github.io completed. Theme decision made (custom theme over Minimal Mistakes overrides). This tracking doc created.
- **2026-09-11**: Phase 1 (layout foundation) complete. Custom theme built from scratch — layouts, includes, and SCSS all match the WordPress site's structure (topbar, two-tier nav, full-bleed hero, dark-card feature row, chevron divider, accent-bar intro block, footer nav bar). Verified locally via `bundle exec jekyll serve` with browser screenshots of every page at desktop and mobile widths, plus a clean `bundle exec jekyll build`. Existing page/post/hall content was ported into the new front matter schema without content changes (Phase 2 content expansion — About copy, Membership sections, new Members page, hall photo galleries, Contact phone numbers — is still outstanding, see Phase 2 above).
- **2026-09-11**: Fidelity pass in response to owner feedback ("must be much closer to the original — people are afraid of change"). Pulled exact colors/fonts/assets from the live site's computed CSS and reused its actual texture images rather than approximating. See section 6a below for details.
- **2026-09-11**: Hero/banner fix in response to follow-up feedback singling out the top banner. Switched to the original's actual banner image (`slide1.png`) with matching fixed-height, crop-anchor behavior instead of a generic responsive photo hero. See section 6b below.
- **2026-09-11**: Header/nav fix after the owner compared header screenshots directly. Fixed tagline font (Copperplate, not body font), un-uppercased the Supreme/State Council utility links, added the original's pipe-divider nav style (border-right per link, not flex gaps), and removed our invented logo background box in favor of the original's baked-in-white-background logo file. See section 6c below.
- **2026-09-11**: Header structure fix — the header was still two stacked full-width bars rather than the original's actual layout (logo spanning the full header height, with a stacked tagline/nav column to its right). Merged the topbar and masthead into one component and rebuilt the CSS around that structure. See section 6d below.
