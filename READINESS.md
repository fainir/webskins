# WebSkins - Readiness

Every row serves [GOAL.md](GOAL.md) and portfolio PT07. Done is verified, cut, owner or waiting. Existing installed1.0.5 acceptance and public API release are retained; Store distribution is separate.

## Scope

- Installed accepted extension1.0.5 is preserved. Separate1.0.6 popup candidate closes U1; public Chrome Store still1.0.2 on October29. No Store check again before October30.
- API/privacy: https://webskins-api-production.up.railway.app/health and /privacy.
- Source is this existing private repository; Node24 for API and checks. [Run/deploy/rollback](README.md).
- Prior evidence: [acceptance index](qa/accepted.md). Preserve approved ZIP and dist; no rebuild in place for ledger work.

## Flows and gates

| ID | Flow/gate | Status | Evidence/next step | Serves |
|---|---|---|---|---|
| F1 | Actual installed generation/refinement/apply/save/reload/remove and restored reload | verified | October27 actual1.0.5 Settings and page DOM; owner-entered session key never read/exported. [Retained proof](qa/accepted.md) | [Goal](GOAL.md) |
| F2 | Bounded rendered capture, per-origin consent/revocation, hidden/form exclusion and session-only key | verified |21 extension checks; compiled capture/resource probes and actual Settings accepted. [Proof](qa/accepted.md) | [Goal](GOAL.md) |
| F3 | Public skins, private management keys, scoped deletion, quotas and restore | verified | Actual synthetic API ownership/counter/health/SQLite restore and published privacy source accepted. [Proof](qa/accepted.md) | [Goal](GOAL.md) |
| U1 | Remaining popup screens, keyboard/focus, visible empty/loading/error feedback and contrast | verified | October29 separate1.0.6 candidate: actual compiled400x600 DOM with synthetic Chrome facade. Keyboard history, focus/dialog loop/Escape, persistent truthful errors, storage/community/model/clear retry; six screenshots, text contrast≥5.31:1, no uncaught errors or external requests. [Proof](qa/popup/notes.md). Does not replace retained installed/provider acceptance | [Goal](GOAL.md) |
| G1 | Reproducible source-only checks, dependency audit and documented deployment/rollback | verified | [Isolated workflow proof](qa/ci.md):21 extension checks, backend ownership/restore, both clean installs/build and zero runtime vulnerabilities. Accepted dist/ZIP unchanged | [Goal](GOAL.md) |
| G2 | Phone web-app Lighthouse gate for extension popup | cut (not applicable) | This is a fixed desktop Chrome extension popup, not a phone website. Verify its real viewport/keyboard UI in U1; The extension popup is unchanged; the new owned public landing page is covered separately by A1 | [Goal](GOAL.md) |
| G3 |1.0.5 package, manifest, privacy and accurate Store copy match | verified | All13 accepted dist files match ZIP; exact manifest summary, detailed listing, release notes/privacy prepared. [Proof](qa/accepted.md) | [Goal](GOAL.md) |
| G5 |1.0.6 replacement candidate package and source workflow | verified | All22 extension tests, synthetic backend ownership/restore, clean installs/build and both runtime audits pass in disposable source copy. Candidate ZIP matches all13 files, manifest differs from1.0.5 only in version, accepted dist/ZIP unchanged. [Candidate](qa/store-candidate.md) | [Goal](GOAL.md) |
| R1 | Publish the version-aware privacy document on existing API | verified | Existing rollout SUCCESS; public health/backup200, exact current privacy and375/1440 version-disclosure checks pass without external requests or page errors. [Public release/rollback](qa/privacy-release.md) | [Goal](GOAL.md) |
| R2 | Share the WebSkins homepage with its owned preview | verified | [PR #18](https://github.com/fainir/webskins/pull/18) serves the canonical and preview on the [public site](https://webskins-api-production.up.railway.app/). Both backend tests and the audit passed. The live PNG and homepage match the candidate. The 375 px and 1440 px browsers showed the Store link and saved analytics off. Railway retained the volume, health and privacy. | [Goal](GOAL.md) |
| R3 | Make the public WebSkins homepage discoverable from a root sitemap | verified | [PR #19](https://github.com/fainir/webskins/pull/19) passed both backend checks. Live [robots.txt](https://webskins-api-production.up.railway.app/robots.txt) and [sitemap.xml](https://webskins-api-production.up.railway.app/sitemap.xml) returned HTTP 200 with the expected types and exact canonical homepage. Health and privacy passed. Railway retained the existing volume and reported an empty file-service manifest. | [Goal](GOAL.md) |
| R4 | Verify the WebSkins URL-prefix property in Google Search Console | verified | [PR #20](https://github.com/fainir/webskins/pull/20) passed local CI. The production route served Google’s exact file with direct HTTP 200. Search Console verified ownership, processed the sitemap with one page discovered and showed the homepage indexed on December 14. [Sitemap report](https://search.google.com/search-console/sitemaps?resource_id=https%3A%2F%2Fwebskins-api-production.up.railway.app%2F). | [Goal](GOAL.md) |
| R5 | Show a readable article before asking visitors to install WebSkins | verified | [PR #21](https://github.com/fainir/webskins/pull/21) passed website CI and independent keyboard review. The [live demo](https://webskins-api-production.up.railway.app/reading-demo), [directory link](https://webskins-api-production.up.railway.app/reading-demo/chrome-directory), homepage and sitemap matched the release. Both live browser widths sent consented views and Store clicks to intercepted GA4 and Mixpanel collectors. Production health and backup passed. | [Goal](GOAL.md) |
| G4 | Hosted CI execution | verified | [Current-main run41426408182](https://github.com/fainir/webskins/actions/runs/41426408182) succeeds onb8eb166e. Included allowance renewed with paid cap still$0. Installed-candidate acceptance and Store publication remain O1/W1. | [Goal](GOAL.md) |
| O1 | Complete installed1.0.7 acceptance, then upload its accepted ZIP to the existing Store item | owner | The earlier1.0.6 upload is superseded; do not submit it. Keep installed1.0.5/dist intact. Owner-only candidate load and later Store submission will be staged by the coordinator, one action at a time. [Guide](</Users/nirfeinstein/Documents/ChatGPT/almost finished projects + marketing/artifacts/production-readiness-2026-10-26/webskins-store-upload-guide.html>). Browser policy blocks automated extension management/developer-console operation | [Goal](GOAL.md) |
| W1 | Store review and public replacement publication | waiting | Check public listing day after owner submission, at most daily; existing public1.0.2 remains separate | [Goal](GOAL.md) |

## October30 analytics request

| ID | Flow / gate | Status | Evidence / next step |
|---|---|---|---|
| A1 | Optional public website analytics, safe fixed events, consent/withdrawal and private-surface exclusion | verified | [Source and actual-server browser acceptance](qa/analytics.md);24 checks at375/1440, build/config checks and visually reviewed screenshots. No genuine provider receipt is claimed |
| A2 | Configure the correct existing projects/stream privacy settings, deploy and verify real receipt | verified | Matching manual-only Google and free website Mixpanel projects configured by existing-image release b3fe9a8a. Actual375/1440 Google204/MP1/BLok, consent/withdrawal/private-policy/DNT/GPC pass. Installed extension/packages/marketplace data and owner-only Store step preserved. [Acceptance](qa/analytics.md). |
| A3 | Consented Betterloop on the owned public landing page | verified | Existing API deployment98282f09 is SUCCESS. Real375/1440 HTTP200/ok, default off, safe pageview, withdrawal/identifier cleanup/reload, saved-allow policy exclusion and DNT/GPC pass. This is retained earlier partial proof; A2 supersedes its activation state. [Log](qa/analytics-live-partial.log), [phone](qa/analytics/live-partial-375.jpg), [desktop](qa/analytics/live-partial-1440.jpg). |

## Log (last10)

-2026-10-31 - Owned website Contact/Terms/Privacy and Free/Anthropic-BYOK labels are live. Backend-only release, exact source/health/backup,375/1440 UI and actual contact GmailINBOX/Reply-To pass. Installed1.0.5, separate1.0.6 candidate, Store boundary, marketplace data and existing configuration retained. [Acceptance](readiness/contact-email-costs.md).

-2026-10-30 - All-three website analytics is live/public-accepted at375/1440 on the existing image/data volume. Matching free dashboard projects and saved manual-only Google verified; no extension/package/Store or private credential change. [Acceptance](qa/analytics.md).

-2026-10-29 - Version-aware API privacy is live/public-accepted at375/1440. Separate1.0.6 popup/package/workflow gates pass and existing pending Store guide points to replacement ZIP; installed1.0.5 remains unchanged. No buildable row remains; Store/hosted-CI owner and review waits retained.

-2026-10-29 - Fixed concrete popup recovery/keyboard/contrast defects in separate1.0.6 candidate. Actual400x600 synthetic UI passes; no real AI/community publication, key access, installed extension or accepted package mutation. Coordinator owns privacy rollout and pending Store guide replacement.
-2026-10-29 - Distilled still-valid installed/API/package acceptance into a short ledger. No accepted package/runtime code, browser permission, provider call or Store submission changed. Missing broad popup UX and reproducible CI/docs remain buildable.

## Contact, legal and cost request

| ID | Flow / gate | Status | Evidence / next action |
|---|---|---|---|
| E1 | Discover Contact, Privacy and Terms with clear Free/BYOK costs | verified | Website-only backend release is SUCCESS; exact live assets/health/backup and actual four-page375/1440 UI pass. [Acceptance](readiness/contact-email-costs.md); installed/Store packages unchanged |
| E2 | Contact form emails the owner with a safe reply path and truthful failures | verified | Actual phone form200 → GmailINBOX with exact visitor Reply-To; mock375/1440 failure/retry/idempotency/edits/no-JS checks pass. [Acceptance](readiness/contact-email-costs.md); no new key/account |

## Claude launch offer - October31

| ID | Flow / gate | Status | Evidence / next action |
|---|---|---|---|
| C1 | Choose limited included Claude or optional direct BYOK without leaking a key | verified | Separate1.0.7 candidate:25source cases, actual compiled popup and genuine bounded CSS API pass.13ZIP files match candidate-dist; manifest permissions unchanged. Installed1.0.5/dist and1.0.6 archive retained |
| C2 | New per-mode/site consent, no screenshots or automatic review in included mode | verified | Single fixed-task request with no provider fallback/retry. Existing BYOK consent cannot authorize the hosted path; source/cancellation/recovery checks pass. Public version-specific policy deployment6a892d98 SUCCESS/health200 and actual375/1440 pages accepted |
| C3 | Compiled popup success, exhaustion, cancel and settings recovery | verified | Actual400x600 candidate included/no-key, quota and BYOK recovery pass; [candidate](readiness/claude-beta.md). Genuine installed check remains |
| C4 | Actual installed included AI and updated Store distribution | owner | Genuine published-origin CSS API200 uses800input/1241output; compiled400x600 UI passes. Actual installed1.0.7 check and final Store upload require the owner; no browser-policy workaround. Final package3555cb5562026c42d4dfcadba501bd6a28ea71e3910d7ea2e43fd6be22322fff. [Handoff](readiness/claude-beta.md) |

## Railway compatibility - November2

| ID | Flow | Status | Evidence / next action |
|---|---|---|---|
| OPS1 | Deploy the API without retired legacy config while retaining the accepted extension/data | verified | [Completed configuration/source readback](qa/railway-compatibility.md); SUCCESS, no resolved legacy file, original5000MB/data volume, health/privacy200 and plan0. Accepted extension/candidates untouched. |
