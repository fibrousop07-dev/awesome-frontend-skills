# Conversion and craft playbook

Two modes. Client builds (service/SMB sites) use Part 1. `choruscreate.com` itself uses Part 1 patterns plus Part 2. Palette, fonts and approved direction always win over anything here; this playbook governs structure and trust, not look.

## Aesthetic guardrails (both modes)
- Dark-first studio-editorial (`#121826` base, orchid/citron accents) or a bespoke light/tactile palette chosen per brief. Never pure `#000000` hero backgrounds, purple SaaS gradients, or generic centred-hero-plus-three-cards templates.
- If a project's approved handoff palette differs (e.g. a warm ink + orchid decision), the approved handoff wins; ask before switching.
- No lorem ipsum, no invented stats, reviews, prices, staff, credentials or savings claims. Anything unverified ships as a clearly marked owner-input slot, never as copy.
- GSAP only for animation; honour reduced motion and keyboard access; clean up on unmount.
- Project approval rule still applies: preview and get approval one section at a time. Scaffold all modules, but implement and show one section per approval.

## Part 1: Client site conversion and craft (every service/SMB build)
Adapt each module to the trade. Record per-module the real asset or fact that fills it (or the owner-input slot).

1. **Hero + Dual CTA.** Custom visual showcase: scroll-driven motion, short edited craft montage, or a clean interactive hero. Never generic stock. One high-intent primary CTA (`Book Now` / `Get a Quote` / `Schedule`) plus one low-friction proof CTA (`See Our Work` / `View Projects`). Optional lead capture: exit-intent or delayed slide-in (not on first paint, never an instant modal over the hero; dismissible, remembered, keyboard-closable, never on mobile scroll-jank).
2. **USP Strip.** Directly below the fold: what separates the business locally (specialist credentials, notable/commercial clients, suburb/city authority, warranty or guarantee). Only verified facts.
3. **Before/After Slider.** Interactive comparison slider; mandatory for detailing, trades, renovation, landscaping, cleaning and restoration. Pointer, touch and keyboard (arrow keys, `role="slider"`, aria-valuenow); same framing in both images; real job photos with captions (what, where, time taken when known). Optional curated project/video gallery and social feed embed.
4. **3 or 4-Step Process.** Scannable steps from inquiry to completion with what the customer does and what the business does at each step, plus turnaround where real.
5. **Real Proof / Reviews.** Real, verifiable metrics only: years operating, jobs completed, true star rating and review count with source. Written reviews plus video testimonials where they exist. If none yet, show the work and leave an owner-input slot; never fabricate.
6. **Owner About / Behind the Work.** The owner's or team's real face, story and on-the-job visuals. Never an anonymous brochure. Photo shoot or supplied-photo request goes in the asset plan.
7. **Tiered Pricing + Add-On Booking/Quote Flow.** Clear packages with the highest-value tier anchored as **Most Popular**. Only genuine time-bound or seasonal offers (real dates, real terms, no fake countdowns or scarcity). Automated online booking or quote form with niche-specific high-margin add-ons (priority turnaround, maintenance plan, service extras), a persistent bottom CTA bar on mobile and a click-to-call `tel:` link. Prices come from the owner; otherwise use pricing placeholders.

### Scaffold contract
Every generated site gets these as separate, self-contained components (names adapt to the stack): `Hero` (+`DualCta`), `UspStrip`, `BeforeAfterSlider`, `ProcessSteps`, `ProofReviews`, `OwnerAbout`, `PricingTiers`, `BookingQuoteFlow` (+`AddOns`), `StickyCta`/`ClickToCall`. Content lives in one typed data file per site (`content.*`) so slots are visible and nothing is hard-coded. Missing real content renders an obvious dev-only owner-input slot flagged in the build report, and a production build fails or warns loudly if a slot is still empty. A module may be omitted only with a one-line reason (e.g. no before/after for a non-visual trade).

### Checks before reporting finished
Grep for lorem, "10,000+", "5-star", round-number stats without a source; confirm each metric has a source in the content file; test slider with mouse, touch and keyboard; test lead-capture trigger timing and dismissal; verify `tel:` link and booking submit path; 1440, 820 and 390 screenshots.

## Part 2: `choruscreate.com` studio mode
Applies only when building or updating ChorusCreate's own site. Positioning: independent web developers. Pricing rule from the project handoff stays binding: use confirmed rates from `website/backend/src/fixedRates.ts` and leave unreviewed extras and agency benchmarks as placeholders. The figures below came from the owner brief of 15 December 2026; confirm against `fixedRates.ts` before publishing any of them.

- **Craft-first hero.** Open with the interactive 3D studio desk or pre-rendered motion hero and tactile studio aesthetic (`#121826`, orchid and citron accents, subject to the approved palette decision) rather than agency-speak. Dual CTAs: inspect live work, start a build. Keep the desk object-scale issue in memory in mind.
- **Proof without fluff.** Real shipped work and interactive demos: Aviraaj Motors, DCM Vastra, StoneMC, FibChess, plus live capability demos (instant quote calculator, AI concierge preview). Zero agency vanity metrics.
- **4-step studio pipeline.** Brief & Preview Walkthrough, Custom Build & Motion/3D Production, Review & Polish, Launch & Ongoing Care. Remember the outreach caller need not be the builder; never imply one person does both.
- **Anchored tiers and retainers.** Custom site builds beside recurring plans (Launchpad $99/mo; ChorusCare $199-$299/mo) and clear add-ons (short-form/motion deliverables, AI voice/chat receptionist integration, $9/mo VDS hosting) so prospects can self-select. Currency display comes from the fixed-rate source, not conversion.
