# Seido

Seido is a multi-tenant SaaS platform for property management. It coordinates maintenance work — called **interventions** — between property managers, contractors, and tenants.

This is a code showcase; the actual project's code will be shared in person and the running application will be demoed.

---

## The Problem

Property managers handle maintenance requests across dozens of buildings. They need to assign contractors, collect quotes, schedule visits, and keep tenants informed — all scoped tightly to their agency, and with no data leaking between clients.

Seido tracks an intervention from first report to final sign-off, in one place.

---

## Who Uses It

| Role | What they do in Seido |
|---|---|
| **Manager** | Triage requests, assign contractors, approve quotes, manage scheduling |
| **Contractor** | View assigned jobs, submit quotes, propose time slots, mark work complete |
| **Tenant** | Report issues, confirm visit times, validate completed work |
| **Owner** | Read-only visibility into their properties; access to the internal chat thread |

Portal users (tenants, owners, contractors) are `User` records linked to a `Contact`. Their access is derived from `ContactAssignment` records — which properties or units they're attached to.

---

## The Intervention Lifecycle

An intervention moves through 11 statuses. The transitions are enforced by a custom state machine (see `app/models/concerns/intervention_status_machine.rb`).

```mermaid
stateDiagram-v2
    [*] --> request: Tenant submits

    request --> approved: Manager approves
    request --> rejected: Manager rejects
    request --> cancelled

    approved --> request_quote: Quote needed
    approved --> scheduling: No quote needed
    approved --> cancelled

    request_quote --> scheduling: Quote accepted
    request_quote --> cancelled

    scheduling --> planned: Time slot confirmed
    scheduling --> cancelled

    planned --> closed_by_service_provider: Contractor marks done
    planned --> cancelled

    closed_by_service_provider --> closed_by_tenant: Tenant validates
    closed_by_service_provider --> cancelled

    closed_by_tenant --> closed_by_manager: Manager finalises
    closed_by_tenant --> cancelled

    rejected --> [*]
    closed_by_manager --> [*]
    cancelled --> [*]
```

---

## Tech Stack

- **Rails 8.1** with Hotwire (Turbo + Stimulus)
- **PostgreSQL** with Row Level Security for tenant isolation
- **Tailwind CSS v4** (uses `@theme` block, no config file)
- **ViewComponent** for all UI components
- **Pundit** for authorization
- **ActionCable** for real-time chat
- **Minitest** + FactoryBot + **Cuprite** for system tests

---

## Key Decisions

### Pundit + Row Level Security

Pundit was the natural fit for authorization — it's the Rails standard, and it handles the role complexity here well (managers, contractors, tenants, and owners all see different things and can do different actions).

RLS came in separately. Several prospective clients operate in regulated industries and require database-level tenant isolation as a contractual condition. So each request sets a PostgreSQL session variable (`app.current_team_ids`) and the database enforces the boundary transparently — Rails doesn't even see rows it shouldn't.

The two layers end up complementing each other well, but they solve different problems: Pundit handles *"can this user do this action"*, RLS handles *"can this database connection see this row at all"*. A bug in application code (e.g. a missing `policy_scope` call) can't leak another tenant's data because the database already filtered it out.

See `db/migrate/20260309163014_enable_row_level_security.rb` for how the policies are defined.

---

### A custom state machine instead of AASM

The intervention lifecycle is simple enough that a `TRANSITIONS` hash and three methods cover everything needed: `may_transition_to?`, `transition_to!`, and `terminal?`. No DSL, no callbacks magic, no gem to keep up to date.

AASM would have worked, but it adds complexity (state callbacks, event definitions, guard clauses) that this use case doesn't justify. The custom version is ~40 lines and immediately readable.

See `app/models/concerns/intervention_status_machine.rb`.

---

### ViewComponent instead of partials

Partials become hard to reason about quickly — implicit locals, shared state through instance variables, no clear interface. ViewComponent enforces a proper Ruby object with explicit arguments, which makes components predictable and testable in isolation.

The other reason: keeping ERB clean. A component renders a button, a badge, a card — the template stays readable. A partial tends to accumulate logic over time until you're reading a wall of ERB to understand what's on screen.

See `app/components/button_component.rb` for a representative example — it handles 11 variants, 4 sizes, links vs buttons, Turbo Frame targeting, and accessibility attributes, but the ERB template that uses it stays a single line.

---

### Hotwire instead of a JS framework

I'd worked with Vue for a couple of years previously, so this was partly a deliberate choice to revisit the Rails monolith and see how much the frontend side had evolved. The answer, at least for this kind of app, is: quite a lot.

The interactivity requirements here — real-time chat, flash notifications, modal forms, inline status transitions — are all covered by Turbo Streams and ActionCable without a separate frontend framework. No build step, no API layer, no duplicated state.

The system test suite uses **Cuprite** (Chrome via CDP) rather than Selenium. While investigating a Turbo form submission issue I noticed Selenium wasn't handling `<button type="submit">` reliably in headless Chrome — I went down that rabbit hole further than was probably necessary. Cuprite talks to Chrome directly via the DevTools Protocol, bypassing Selenium's WebDriver layer, which means it triggers the same DOM events a real user would — exactly what Turbo listens to.

---

### `structure.sql` instead of `schema.rb`

Rails' default `schema.rb` can't represent PostgreSQL-specific features — RLS policies, custom functions, partial indexes, etc. Switching to `structure.sql` means the full database definition is in version control and migrations round-trip correctly. The trade-off is that diffs are noisier, but for a project using RLS, there's no real alternative, as I understand it.

---

## Screenshots

**Dashboard — manager view**
![Dashboard manager view](screenshots/manager_view_dashboard.png)

---

**Intervention — manager view** (both chat sections visible)
![Intervention manager view](screenshots/manager_view_intervention_a.png)
![Intervention manager view](screenshots/manager_view_intervention_b.png)

---

**Intervention — tenant view** (internal chat hidden)
![Intervention tenant view](screenshots/tenant_view_intervention.png)

---

**Component library** (searchable, dev-only route)
![Searchable component library](screenshots/searchable_component_library.png)

---

**ButtonComponent variants**
![Button component variants](screenshots/button_component_variants.png)
