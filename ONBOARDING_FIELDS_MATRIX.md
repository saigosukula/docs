# Onboarding Fields — One Matrix (all org types)

Every field collected during onboarding, in a single table. Columns are the org types;
each cell says whether that field applies to that org type.

**Legend**

- **R** — Required
- **R*** — Required to activate the org (`is_active`)
- **R (cond.)** — Required only when a related field triggers it (e.g. billing address only if "billing same" = No)
- **O** — Optional (collected but never required)
- **—** — Not collected for this org type

**Column notes**

- **OEM** is **SHAED-admin-provisioned only** — there is no OEM invite flow and no OEM CSV template. It collects only the shared base (org + location + primary contact) and has **zero OEM-specific fields**. For activation it falls back to the **partners** rule set. It is the top of the hierarchy / the inviter, so it has no parent relationship of its own.
- **Partner** = all four partner archetypes (Upfitter, Logistics, Body Manufacturer, Equipment Manufacturer). They share one schema; the only per-subtype difference is `org_type` itself and that `installing_bodies` shows only for **Upfitter**.
- **PNI Fleet Account** is a superset of **Fleet Account** — it collects everything the general fleet-account flow does, plus the PNI-only fields at the bottom.

---

| Field | Stored as | OEM | Dealer | Partner | Fleet Account | PNI Fleet Account |
|---|---|---|---|---|---|---|
| **— Organisation —** | | | | | | |
| `org_name` | `organisation.name` | R | R | R | R | R |
| `org_type` / `types` | `organisation.types` | R (`oem`) | R (`seller`) | R (partner archetype[s]) | R (`buyer`) | R (`buyer`) |
| `slug` | `organisation.slug` | O | O | O | O | O |
| `org_address` | `organisation.address` | R* | R* | R* | R* | R* |
| `org_domain` | `organisation.domain` | O | O | O | O | O |
| `plan` | `organisation.plan` | O | O | O | O | O |
| `alias_names` | `org_metadata.alias_names` | — | — | — | O | O |
| `finfan_code` | `org_metadata.finfan_code` | — | — | — | R* | R* |
| `payment_terms_days` | `org_metadata.payment_terms_days` | — | — | — | R* | R* |
| **— Primary contact —** | | | | | | |
| `primary_contact_name` | `org_metadata.primary_contact.name` | R | R | R | O | R |
| `primary_contact_email` | `org_metadata.primary_contact.email` | R* | R* | R* | R* | R* |
| `primary_contact_role` | `org_metadata.primary_contact.role` | O | O | O | O | O |
| `primary_contact_phone` | `org_metadata.primary_contact.phone` | O | O | O | O | O |
| **— Relationship / invite —** | | | | | | |
| `connection_type` | `organisation_relationship.connection_type` | — (top of hierarchy) | R | R | R | R |
| `via_dealer_ids` (fan-out / "Select Dealers") | routing only, not persisted | — | O | R (unless inviter is dealer-scoped) | O | O |
| `send_email` | behavior flag, not persisted | O | O | O | O | O |
| **— Location (≥1 mandatory for every org) —** | | | | | | |
| `location_name` | `resource.name` | R | R | R | R | R |
| `location_address` | `resource.address` | R* | R* | R* | R* | R* |
| `location_state_code` | `resource.attributes.state_code` | O | O | O | O | O |
| `location_zip_code` | `resource.attributes.zip_code` | O | O | O | O | O |
| `location_contact_name` | `resource.attributes.primary_contact.name` | O | O | O | O | O |
| `location_contact_email` | `resource.attributes.primary_contact.email` | O | O | O | O | O |
| `location_contact_phone` | `resource.attributes.primary_contact.phone` | O | O | O | O | O |
| `brands` (Stellantis brand multi-select) | `resource.attributes.brands` | R | O | — | — | — |
| **— Dealer-only —** | | | | | | |
| `dealership_code` (globally unique) | `resource.attributes.dealership_code` | — | R* | — | — | — |
| body-code sidecar (Make / Model Year / Body Code / description) | `resource.attributes.brands[].body_codes` | — | O | — | — | — |
| **— Partner-only —** | | | | | | |
| `ship_thru_codes` | `resource.attributes.ship_thru_codes` | — | — | O | — | — |
| `installing_bodies` (body type, lead-time min/max, install-cost min/max) | `resource.attributes.installing_bodies` | — | — | O (Upfitter only) | — | — |
| **— PNI Fleet Account only —** | | | | | | |
| `lightyear_id` (DMS Lightyear ID; soft-unique) | `org_metadata.lightyear_id` | — | — | — | — | R (sales-only) |
| `dba` | `org_metadata.dba` | — | — | — | — | O |
| `corp_type` | `org_metadata.corp_type` | — | — | — | — | O |
| `tax_id` (EIN) | `org_metadata.tax_id` | — | — | — | — | O |
| `years_in_business` | `org_metadata.years_in_business` | — | — | — | — | O |
| `vocation` (Fleet / Dealer / Individual / Rental) | `custom_attributes.vocation` (org) | — | — | — | — | O |
| `estimated_forecast` | `custom_attributes.estimated_forecast` (org) | — | — | — | — | O (sales-only) |
| `tax_exempt` (Yes/No) | drives the two rows below | — | — | — | — | R |
| `tax_exempt_number` | `org_metadata.tax_exempt_number` | — | — | — | — | R (cond.) |
| `tax_exempt_form` (file) | document, `doc_kind=tax_exempt_form` | — | — | — | — | R (cond.) |
| `secondary_contact` | `custom_attributes.secondary_contact` (org) | — | — | — | — | O |
| `accounts_payable_contact` | `custom_attributes.accounts_payable_contact` (org) | — | — | — | — | R |
| `sales_rep` | `custom_attributes.sales_rep` (edge) | — | — | — | — | O (sales-only) |
| `billing_same` (Yes/No) | drives `billing_address` | — | — | — | — | R |
| `billing_address` | `org_metadata.billing_address` | — | — | — | — | R (cond.) |
| `payment_terms_days` (per-dealer edge variant) | `custom_attributes.payment_terms_days` (edge) | — | — | — | — | O |
| `approval_letter` (file) | document, `doc_kind=approval_letter` | — | — | — | — | R (cond.: sales rep & terms > 10 days) |
| `form_of_payment` (Check / Wire / ACH / Capital Partner) | `custom_attributes.form_of_payment` (edge) | — | — | — | — | R |
| `capital_partner` | `custom_attributes.capital_partner` (edge) | — | — | — | — | R (cond.) |
| `monthly_flooring` (Yes/No) | `custom_attributes.monthly_flooring` (edge) | — | — | — | — | O (sales-only) |
| `flooring_rate` (%) | `custom_attributes.flooring_rate` (edge) | — | — | — | — | O (sales-only) |
| `has_fleet_agreement` (Yes/No) | drives the three rows below | — | — | — | — | R |
| `oem` (per agreement) | `custom_attributes.oems` (edge) | — | — | — | — | R (cond.) |
| `finfan_code` (per agreement) | `custom_attributes.finfan_codes` (edge) | — | — | — | — | R (cond.) |
| `incentive_agreement` (file, per agreement) | document, `doc_kind=incentive_agreement` | — | — | — | — | R (cond.) |
| `handles_ttl` (Yes/No — Pritchard handles title/tag/license?) | drives the TTL/MSO block | — | — | — | — | R |
| `poa` (Power of Attorney, file) | document, `doc_kind=power_of_attorney` | — | — | — | — | R (cond.: TTL = Yes) |
| `insurance` (file) | document, `doc_kind=insurance` | — | — | — | — | R (cond.: TTL = Yes) |
| `titling_same` / `titling_name` / `titling_address` | `org_metadata.ttl.titling` | — | — | — | — | R (cond.: TTL = Yes) |
| `garaging_address` | `org_metadata.ttl.garaging_address` | — | — | — | — | R (cond.: TTL = Yes) |
| `has_lienholder` / `lienholder_name` / `lienholder_address` | `org_metadata.ttl.lienholder` | — | — | — | — | O |
| `titling_contact` (name, email; phone optional) | `org_metadata.ttl.titling_contact` | — | — | — | — | R (cond.: TTL = Yes) |
| `mailing_same` / `mailing_name` / `mailing_address` | `org_metadata.ttl.mailing` | — | — | — | — | R |
| `same_assignment` / `assignment_name` / `assignment_address` | `org_metadata.ttl.assignment` | — | — | — | — | R (cond.: TTL = No) |
| `odometer_section` / `odometer_statement` / `bill_of_sale` | `org_metadata.ttl.odometer`, `.bill_of_sale` | — | — | — | — | R (cond.: TTL = No) |
| `mso` (Manufacturer Statement of Origin, file) | document, `doc_kind=mso` | — | — | — | — | O |

---

**PNI wizard/application meta** (tracked by the draft store, not user-entered form fields):
`onboarding_application.status` (`in_progress` / `ready_for_activation` / `active` /
`abandoned`), `onboarding_application.last_step` (resume point),
`onboarding_application.draft` (full in-progress form snapshot).
