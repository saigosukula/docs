# Dealer-Group → Dealer Hierarchy — Design Idea / Plan

**Date:** 2026-07-14 · **Author:** Sai Gosukula (with Claude analysis)
**Status:** IDEA / NOT STARTED — captured for later execution
**Repos affected:** shaed-onboarding-service (primary), shaed-dealer-dashboard (UI), possibly authz/token flow

---

## 1. Problem

We are moving from **dealership-group-driven** onboarding to **dealer-driven** onboarding:

- **Old model:** the dealership group is the `organisation` (point of power); each dealer
  rooftop is only a `resource` (type=location) under it. Everything (edges, workspaces,
  activation, permissions) binds to the group.
- **New model (already being exercised):** each **dealer is its own `organisation`**,
  carrying its own single location resource (same name — e.g. org "Chrysler of Forest City"
  + location "Chrysler of Forest City"). The dealer org transacts directly: it invites fleet
  accounts (e.g. Sunbelt Inc MN) and partners, and holds the `seller_to_buyer` /
  `seller_to_*` relationship edges itself.

What's missing: **a group tier above the dealers.** Pritchard (and most multi-store
companies) have a **global support team** that manages all locations, vehicle details, etc.
We cannot give one user 50 per-org authorization entries in their token — overkill, bad UX,
and token bloat.

## 2. Proposed solution

Create a **parent organisation** per company (e.g. "Pritchard Companies") and link it to
each dealer org with a **new relationship edge type**:

```
dealer_group_to_dealer            (parent = group org, child = dealer org)

        [ Pritchard Companies ]           ← dealer-group org (does NOT transact)
        /          |          \
[Chrysler of   [Dealer 2]   [Dealer 3]    ← dealer orgs (types=[seller], own their
 Forest City]                               location resource, hold all business edges)
     |
  seller_to_buyer → [Sunbelt Inc MN]      ← business edges bind to the DEALER, never the group
```

**Access rule:** whoever has a role on the group org can access/manage **everything under
every dealer** connected via `dealer_group_to_dealer`. Dealer-level users stay scoped to
their own dealer org. Token carries ONE org (the group); expansion to child dealers happens
server-side.

## 3. What has to change (from codebase analysis)

### 3.1 Enum + matrix (shaed-onboarding-service)

- `ConnectionType` enum (`app/core/models.py` ~line 47): add `dealer_group_to_dealer`.
  PG enum `connectiontype` needs `ALTER TYPE ... ADD VALUE` migration —
  **run on demo clone first** (127.0.0.1:5433), never prod without approval.
- `_CONN_TYPE_ENDPOINTS` (`app/routes/admin_v2.py` ~4225): add an entry. Requires deciding
  the group org's `types[]` (see Open Questions) — e.g. `({"seller"}, {"seller"})` if the
  group is typed as seller, or a new archetype.
- Note: the invitation path now enforces the **inviter side** of this matrix (step 4a-bis
  in `execute_org_invitation`, added 2026-07-14) — a new connection type must have a
  correct entry or every invite with it 400s.

### 3.2 Keep structure OUT of business-edge views

`organisation_relationship` rows are treated everywhere as **business** edges. Every
consumer must learn to treat `dealer_group_to_dealer` as **structural** and exclude (or
special-case) it:

- Org profile builders v1/v2/v3 + paginated (`app/routes/orgs.py` — upstream/downstream
  serializers, `rel_summary`, `_count_relationships`).
- Network graph (`app/services/network_graph*.py`).
- Edge-scoped fields lens (`app/services/edge_scoped_fields.py`) — finfan/payment-terms/
  lightyear stay on the **dealer's** buyer edges; nothing edge-scoped on the group link.
- PNI tenant-sync payload builders (`admin_v2.py` `build_payload_for_*`) — confirm PNI
  contract ignores or understands the new type.

### 3.3 Access inheritance (the core feature)

- User profile (`app/routes/users.py` `build_user_profile_data`): a role on the group org
  must expand to scopes over each connected dealer org (or the consuming services must do
  the expansion). Today the profile only lists orgs the user has a direct `UserOrgRole` in.
- The **backward-profile hub roll-up** (`users.py` ~299-343) already does a 2-level
  hub→customer expansion but with **hardcoded hub org ids (Pritchard/Amerit)**. This is the
  natural thing to generalize: replace hardcoded hubs with "orgs reachable via
  `dealer_group_to_dealer`".
- `x-active-org-id` handling: allow acting as a dealer org when the caller's role is on its
  parent group (resolve via the edge).
- Cache warmers (`app/cache/warmer.py`) must warm the expanded profiles.

### 3.4 Group must not transact

- Enforce: no business edges where the group org is parent/child (except the structural
  link). Could extend the invitation/connect compat checks: if inviter has the
  "group" marker and connection_type isn't `dealer_group_to_dealer` → 400.
- Group's own profile becomes a **roll-up view** (children's workspaces / orders / trucks
  aggregated) — net-new UI + API work.

### 3.5 UI (shaed-dealer-dashboard)

- Group-level login lands on a consolidated multi-dealer view; dealer picker instead of
  50 sidebar entries.
- `HierarchyContext` already models an org hierarchy client-side — wire it to the new edge.
- Invite dialogs: group users inviting "as" a dealer must send the dealer's org id as
  `inviting_org_id` (the acting-org axis), not the group's.

## 4. Alternative considered (and why edge won)

An `organisation.parent_org_id` column (or the existing-but-unused `org_path`/`depth`
columns) could model the hierarchy. Rejected for now because:

- The edge approach reuses existing invitation/connection plumbing (create, expire,
  audit-log events) with zero schema migration beyond the enum value.
- Group membership can be time-boxed/soft-deleted like any relationship (`expires_at`,
  `is_active`).
- Downside: every relationship consumer must filter the structural type (§3.2) — this is
  the main tax. If the filter burden proves too large, revisit `parent_org_id`
  (+ `org_path`/`depth`, which already exist unused on `organisation`).

## 5. Open questions (decide before building)

1. **Group org `types[]`** — reuse `seller`? add a new `OrgType` (e.g. `dealer_group`)?
   New type = PG enum migration + `template_kind_from_org_types` /
   `pick_primary_type` updates; reusing `seller` risks the group passing seller-only
   gates (e.g. `dealership_code` requiredness in `app/services/dealership_code.py`).
2. **Does the group org get a workspace/Keycloak client?** `workspace_config` auto-seeds a
   default row per org insert — probably fine, but confirm the group's login story.
3. **Activation:** does a group org need activation at all (it can't transact)? Probably a
   trivial always-active path.
4. **Depth:** one level only (group → dealer) or arbitrary nesting? Recommend hard-cap at
   one level initially — every consumer walk stays a single hop.
5. **PNI sync contract** — how does the group tier appear (or stay invisible) to PNI?
6. **Migration of the existing Pritchard hub** — the hardcoded hub ids in
   `users.py:273-276` should become `dealer_group_to_dealer` edges from a real
   "Pritchard Companies" group org.

## 6. Related context (already landed 2026-07-14)

While exercising the dealer-driven flow, dealer "Chrysler of Forest City" (seller) invited
"Sunbelt Inc MN" (buyer) and the edge came out `oem_to_buyer` — invisible in every view.
Root cause + fixes (pending local test / commit):

- **UI:** `network-workflow-dialogs.tsx` derived connection types from fan-out only —
  dealer-view (no fan-out) fell into the OEM branch. Fixed with `sellerShape = hasFanout ||
  inviterIsDealer` (signal: `defaultDealerOrgId`).
- **Backend:** `execute_org_invitation` now enforces inviter-side compat (step 4a-bis) on
  the direct path, mirroring the connect path's 3c.
- **Data:** the one bad row (Chrysler → Sunbelt) flipped to `seller_to_buyer` in
  `shaed-onboarding-service-test-stellantis`; audit found no other corrupt rows.

Lesson for this plan: connection types inferred from UI context are fragile — the new
`dealer_group_to_dealer` flow must rely on backend validation, not UI discipline.
