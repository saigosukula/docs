# Org Onboarding — Fields Collected

Covers every org template the onboarding service supports: **Fleet Account (Customer)**,
**Dealer (Seller)**, and **Partner** (Upfitter / Logistics / Body Manufacturer /
Equipment Manufacturer). Each template collects a different field set — this doc keeps
them in separate sections rather than lumping everything under one generic org form.

A location is **mandatory** to create any of these orgs — none of the templates activate
with zero locations — so location fields are always included in the same table as the
org fields, not split out.

---

## 1. Fleet Account Creation — Onboarding Service (general, non-PNI)

Source: `OrganisationCreatePayload` / `PrimaryContactPayload` / `InitialResourcePayload`
in `app/routes/admin_v2.py`; "Customers" CSV template in `API_REFERENCE.md` §7.1b.

| Field | Required? | Stored as |
|---|---|---|
| `org_name` | Required | `organisation.name` |
| `types` (must include `buyer`) | Required | `organisation.types` |
| `slug` | Optional (auto-generated if omitted) | `organisation.slug` |
| `org_address` | Required to activate | `organisation.address` |
| `org_domain` | Optional | `organisation.domain` |
| `plan` | Optional (default `free`) | `organisation.plan` |
| `alias_name` | Optional | `org_metadata.alias_names` |
| `finfan_code` | Required to activate (unless PNI edge-scoped, see §2) | `org_metadata.finfan_code` |
| `payment_terms_days` | Required to activate (unless PNI edge-scoped, see §2) | `org_metadata.payment_terms_days` |
| `primary_contact_name` | Collected, doesn't gate activation | `org_metadata.primary_contact.name` |
| `primary_contact_email` | Required to activate | `org_metadata.primary_contact.email` |
| `primary_contact_role` | Optional | `org_metadata.primary_contact.role` |
| `primary_contact_phone` | Optional | `org_metadata.primary_contact.phone` |
| `connection_type` | Required | `organisation_relationship.connection_type` |
| `via_dealer_ids` | Optional (OEM invites via multiple dealers at once) | fan-out only, not persisted as a field |
| `send_email` | Optional (default true) | behavior flag, not persisted |
| **`location_name`** | Required (≥1 location) | `resource.name` |
| **`location_address`** | Required to activate | `resource.address` |
| **`location_state_code`** | Optional | `resource.attributes.state_code` |
| **`location_zip_code`** | Optional | `resource.attributes.zip_code` |
| **`location_contact_name/email/role/phone`** | Optional | `resource.attributes.primary_contact.*` |
| **`ship_thru_codes`** | Optional | `resource.attributes.ship_thru_codes` |
| **`brands`** | Optional | `resource.attributes.brands` |
| **`send_email` (per location)** | Optional (default true) | behavior flag, not persisted |

`dealership_code` is **not** collected here — that's Dealers-template-only.

---

## 2. PNI Fleet Account Onboarding (Pritchard Registry wizard)

Collects everything in §1 above (org + mandatory location), **plus** the fields below.
Backed by an `onboarding_application` draft (`app/core/models.py`,
`app/routes/onboarding_applications.py`). Fields marked "sales-only" are hidden when the
customer fills the wizard themselves rather than a Pritchard rep.

| Field | Required? | Stored as |
|---|---|---|
| `lightyear_id` (DMS Lightyear ID) | Required, sales-only; soft-unique — a duplicate routes the application to review instead of rejecting it | `org_metadata.lightyear_id` |
| `dba` | Optional | `org_metadata.dba` |
| `corp_type` | Optional | `org_metadata.corp_type` |
| `tax_id` (EIN) | Optional | `org_metadata.tax_id` |
| `years_in_business` | Optional | `org_metadata.years_in_business` |
| `vocation` (Fleet / Dealer / Individual / Rental) | Optional | `custom_attributes.vocation` (org-level) |
| `estimated_forecast` | Optional, sales-only | `custom_attributes.estimated_forecast` (org-level) |
| `tax_exempt` (Yes/No) | Required | drives the two rows below |
| `tax_exempt_number` | Required if `tax_exempt=Yes` | `org_metadata.tax_exempt_number` |
| `tax_exempt_form` (file upload) | Required if `tax_exempt=Yes` | document, `doc_kind=tax_exempt_form` |
| `secondary_contact.{first_name,last_name,email,phone}` | Optional | `custom_attributes.secondary_contact` (org-level) |
| `accounts_payable_contact.{first_name,last_name,email,phone}` | Required | `custom_attributes.accounts_payable_contact` (org-level) |
| `sales_rep` | Optional, sales-only | `custom_attributes.sales_rep` (relationship edge) |
| `billing_same` (Yes/No) | Required | drives `billing_address` |
| `billing_address` | Required if `billing_same=No` | `org_metadata.billing_address` |
| `payment_terms_days` (per-dealer variant) | Optional alternative to the org-level field in §1, used when PNI relationship is custom-attribute-entitled | `custom_attributes.payment_terms_days` (relationship edge) |
| `approval_letter` (file upload) | Required if sales rep AND payment terms > 10 days | document, `doc_kind=approval_letter` |
| `form_of_payment` (Check / Wire Transfer / ACH / Capital Partner) | Required | `custom_attributes.form_of_payment` (relationship edge) |
| `capital_partner` | Required if `form_of_payment=Capital Partner` | `custom_attributes.capital_partner` (relationship edge) |
| `monthly_flooring` (Yes/No) | Optional, sales-only | `custom_attributes.monthly_flooring` (relationship edge) |
| `flooring_rate` (%) | Optional, sales-only (default 11%) | `custom_attributes.flooring_rate` (relationship edge) |
| `has_fleet_agreement` (Yes/No) | Required | drives the three rows below, repeatable per OEM |
| `oem` | Required if `has_fleet_agreement=Yes` | `custom_attributes.oems` (relationship edge) |
| `finfan_code` (per agreement) | Required if `has_fleet_agreement=Yes` | `custom_attributes.finfan_codes` (relationship edge) |
| `incentive_agreement` (file upload, per agreement) | Required if `has_fleet_agreement=Yes` | document, `doc_kind=incentive_agreement` |
| `handles_ttl` (Yes/No — will Pritchard handle title/tag/license?) | Required | drives the TTL/MSO block below |
| `poa` (Power of Attorney, file upload) | Required if `handles_ttl=Yes` | document, `doc_kind=power_of_attorney` |
| `insurance` (file upload) | Required if `handles_ttl=Yes` | document, `doc_kind=insurance` |
| `titling_same` / `titling_name` / `titling_address` | Required if `handles_ttl=Yes` | `org_metadata.ttl.titling` |
| `garaging_address` | Required if `handles_ttl=Yes` | `org_metadata.ttl.garaging_address` |
| `has_lienholder` / `lienholder_name` / `lienholder_address` | Optional | `org_metadata.ttl.lienholder` |
| `titling_contact.{name,email,phone}` | Required (phone optional) if `handles_ttl=Yes` | `org_metadata.ttl.titling_contact` |
| `mailing_same` / `mailing_name` / `mailing_address` | Required | `org_metadata.ttl.mailing` |
| `same_assignment` / `assignment_name` / `assignment_address` | Required if `handles_ttl=No` | `org_metadata.ttl.assignment` |
| `odometer_section` / `odometer_statement` / `bill_of_sale` (Yes/No) | Required if `handles_ttl=No` | `org_metadata.ttl.odometer`, `org_metadata.ttl.bill_of_sale` |
| `mso` (Manufacturer Statement of Origin, file upload) | Optional | document, `doc_kind=mso` |

**Wizard/application meta (not user-facing form fields, but part of what's collected):**

| Field | Stored as |
|---|---|
| `onboarding_application.status` | `in_progress` / `ready_for_activation` / `active` / `abandoned` |
| `onboarding_application.last_step` | wizard resume point |
| `onboarding_application.draft` | full in-progress wizard form snapshot (JSON) |

---

## 3. Dealer Onboarding (Seller-type orgs)

`organisation.types` includes `seller` — Stellantis/Pritchard-style dealers. No PNI-style
custom-attribute extras exist for dealers; the field set below is the whole picture.

Two entry points collect the same fields: the manual **"Invite Dealer"** guided form in
the dealer-dashboard (`network-workflow-dialogs.tsx`), and the **Dealers CSV bulk-import**
(`bulk-import.type.ts` / "Dealers template" in `API_REFERENCE.md`/`BULK_ONBOARDING_GUIDE.md`).

| Field | Required? | Stored as |
|---|---|---|
| `org_name` (Organisation Name) | Required | `organisation.name` |
| `org_address` | Optional in form; required to activate | `organisation.address` |
| `org_domain` | Optional | `organisation.domain` |
| `primary_contact_name/email/phone` | Name & email required; phone optional; email required to activate | `org_metadata.primary_contact.*` |
| `send_email` | Optional (default true) | behavior flag, not persisted |
| **`location_name`** (e.g. "Chrysler of Forest City") | Required (≥1 location) | `resource.name` |
| **`dealership_code`** (e.g. "CHRY1232", globally unique, dealer-only) | Required | `resource.attributes.dealership_code` |
| **`location_address`** | Optional in form; required to activate | `resource.address` |
| **`location_state_code`** / **`location_zip_code`** | Optional (zip validated) | `resource.attributes.state_code` / `.zip_code` |
| **`brand`** (multi-select, Stellantis brand list) | Optional | `resource.attributes.brands` |
| **`location_contact_name/email/phone`** | Name & email required (or "same as parent org") | `resource.attributes.primary_contact.*` |
| **body-code sidecar** (Make / Model Year / Body Code / description, CSV-only, rides with the dealer upload) | Optional | `resource.attributes.brands[].body_codes` |

`ship_thru_codes` and `installing_bodies` exist on the shared location payload but are
partner-only concepts — not used for dealer locations.

---

## 4. Partner Onboarding (Upfitter / Logistics / Body Manufacturer / Equipment Manufacturer)

All four partner archetypes share **one schema and one CSV template** — only the
`org_type` value(s) tagging the org differ, plus which relationship types are legal
(buyer↔partner relationships are only supported for **Upfitter** and **Logistics**, not
Body Manufacturer or Equipment Manufacturer). No PNI-style custom-attribute extras exist
for partners either.

Three entry points exist: the manual **"Invite Partner"** guided form
(`network-workflow-dialogs.tsx`), the **Partners CSV bulk-import**
(`bulk-import.type.ts`), and a separate **AI document-extraction "Onboard Orgs" wizard**
(`src/pages/onboard/`) that classifies uploaded documents into partner sub-types —
dealers are explicitly excluded from that third wizard.

| Field | Required? | Stored as |
|---|---|---|
| `org_name` | Required | `organisation.name` |
| `org_address` | Optional in form; required to activate | `organisation.address` |
| `org_domain` | Optional | `organisation.domain` |
| **`org_type`** (Partner Type, multi-select: Upfitter / Logistics / Body Manufacturer / Equipment Manufacturer) | Required | `organisation.types` |
| `primary_contact_name/email/phone` | Name & email required; email required to activate | `org_metadata.primary_contact.*` |
| `via_dealer_ids` (Select Dealers, fan-out) | Required unless the inviter is dealer-scoped | fan-out routing only, not persisted |
| `send_email` | Optional (default true) | behavior flag, not persisted |
| **`location_name`** | Required (≥1 location) | `resource.name` |
| **`location_address`** | Optional in form; required to activate | `resource.address` |
| **`location_state_code`** / **`location_zip_code`** | Optional | `resource.attributes.state_code` / `.zip_code` |
| **`location_contact_name/email/phone`** | Name & email required | `resource.attributes.primary_contact.*` |
| **`ship_thru_codes`** (partner-primary concept) | Optional | `resource.attributes.ship_thru_codes` |
| **`installing_bodies`** (per-row: body type, lead-time min/max weeks, install-cost min/max) — shown only when **Upfitter** is selected | Optional; added via `POST /admin/v2/locations`, not on the initial invitation payload | `resource.attributes.installing_bodies` |

`dealership_code` and `brands` are **not** collected for partners.
