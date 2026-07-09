April 2026 — Sai Gosukula full activity summary
Pulled from GitHub API across all of SHAED-Inc. Earlier-April work (Apr 2 + Apr 6) wasn't in your local clones — that's why my git-log answer looked thin.

Numbers
Metric	Count
Pull requests authored	24 (across 5 repos)
Pull requests reviewed (others' code)	1 (shaed-dealer-dashboard #237)
Issues opened	0
Repos touched	7
Days active	~15 (Apr 2, 6, 14, 16, 17, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30)
Commits authored (across SHAED-Inc)	81 — onboarding-service 58, keycloak 8, deal-jacket-ui 6, email-manager 4, keycloak-extensions 3, onboarding-service-ui 2
Per-repo April work
deal-jacket-ui (early April — pre-onboarding-service work)
Apr 2 — Fixed Deal Jacket Roles (PR #121 merged)
Apr 6 — Drag-and-drop fix (PR #123 merged), version bump (PR #124 merged)
shaed-keycloak (Keycloak themes + custom flows)
Apr 14 — Onboarding service mappers (PR #121 merged)
Apr 16 — Stellantis Theme (PR #124 merged)
Apr 21 — Amerit theme without IdP (PR #127 merged)
Apr 29 — Stellantis email password flow (PR #130 merged)
shaed-keycloak-extensions (Custom Keycloak SPIs)
Apr 14 — Backward mapper (PR #10, closed without merge); Onboarding service mappers (PR #11 merged)
email-manager (Welcome-email templates for onboarding flow)
Apr 14 → 21 — Onboarding service templates (PR #3 merged Apr 21)
Apr 24 — Org-invite template enhancements (PR #4 merged)
shaed-onboarding-service (THE big one — 16 PRs, 58 commits)
Apr 14 — Initial commit + first deploy. Containerization, Redis fix, Keycloak user sync, hard-coded-config → env-var refactor, CORS expansion, Amerit duplicate cleanup. (PR #1 still open as dev branch)
Apr 16 — Removed pagination from org profile (PR #2)
Apr 20 — Admin v2 namespace stand-up (PR #5)
Apr 21 — Reference updates + new sections + Adminv2 follow-on (PRs #6, #7)
Apr 22 — Admin APIs (PR #8), user-lookup fix + API_REFERENCE updates (PR #9)
Apr 23 — Admin v2.1 polish (PR #10) — aggregate enhancements, audit fixes
Apr 25 — Admin v2.1 second round (PR #11) — user-invitations, Swagger work
Apr 27 — Swagger request-body docs (PR #14), invitation enhancements (PR #15)
Apr 28 — Swagger request fix (PR #16) — filter swagger, get-org endpoint
Apr 29 — Org-connection with already-connected-org idempotency (PR #17)
shaed-onboarding-service-ui
Apr 17 — Initial commit + scaffold
Apr 28 — Updated org POST/PUT integration
shaed-dealer-dashboard (review-only)
Apr 28 — Reviewed Chanddru's PR #237 (network invitation flow)
Timesheet-shaped entries (paste-and-edit)
Week 1 — Apr 1–6 (2 working days)
Deal Jacket UI fixes. Shipped PR #121 (Deal Jacket roles), PR #123 (drag-and-drop bug), PR #124 (version bump) in deal-jacket-ui. 3 PRs merged.

Week 2 — Apr 14–17 (4 working days)
Onboarding Service launch + Keycloak integration. Initialized the shaed-onboarding-service repo for first deploy: containerization, env-driven config, Redis caching, Keycloak user-sync wiring, CORS allow-list, code refactor. Removed pagination from org-profile read endpoint per UI requirement (PR #2). Built and merged onboarding-service mappers into both shaed-keycloak (PR #121) and shaed-keycloak-extensions (PR #11). Built Stellantis Keycloak theme (PR #124). Authored welcome-email templates for the onboarding flow in email-manager (PR #3). Initialized shaed-onboarding-service-ui repo.

Week 3 — Apr 19–25 (5 working days)
/admin/v2/* API design + buildout — major feature push. Stood up the v2 admin namespace from scratch (PR #5). Built org-invitation flow with duplicate detection, partner-type handling, role assignment (PRs #6, #7, #8). Shipped POST /admin/v2/user-invitations end-to-end (PR #11). Wired network-detail into the aggregate endpoint, added audit-event API fixes, user-lookup endpoint, API_REFERENCE updates (PRs #9, #10). Built out the Amerit Keycloak theme (PR #127). Enhanced org-invite email template (email-manager PR #4).

Week 4 — Apr 27–30 (4 working days)
Swagger polish + late-April requirement changes + idempotent connections. Swagger request-body documentation (PR #14), invitation flow enhancements (PR #15), filter Swagger fix + single-org GET endpoint (PR #16). Made primary-contact optional on org-invitation. Updated UI's POST/PUT integration to match (shaed-onboarding-service-ui). Shipped org-connection idempotency for the "already-connected" case (PR #17). Built Stellantis email-password flow in Keycloak (shaed-keycloak PR #130). Authored design specs (in docs/superpowers/specs/) for follow-on May work: org-profile v2 perspective-aware locations, dealership-code uniqueness, resource send-email + skip-already-connected. Reviewed Chanddru's network-invitation-flow PR on shaed-dealer-dashboard.

Total: ~15 working days, 24 PRs merged across 5 repos, 81 commits, 1 PR review.