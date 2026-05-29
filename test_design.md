# Test Design

## What was tested

| Area | Test file | User |
|---|---|---|
| Login — happy path and locked-out error | `01_login.robot` | `standard_user`, `locked_out_user` |
| Full checkout — form validation, order confirmation | `02_checkout.robot` | `standard_user` |
| Cart — persistence across sorting and navigation, item removal | `03_cart.robot` | `standard_user` |
| Product data — image uniqueness, text integrity, layout | `04_product_integrity.robot` | `problem_user` |
| Visual stability — price consistency, navigation chrome | `05_visual_integrity.robot` | `visual_user` |

## Why these areas

**Login** is the entry point for every user flow. A broken login blocks everything downstream, so it is the highest-value single test.

**Checkout** covers the revenue-critical path end to end. It also verifies interactive button state changes and server-side form validation, which are common regression points.

**Cart** verifies that client-side state is not silently reset by unrelated actions (sorting, external navigation). Silent cart loss is a high-severity UX bug that is easy to miss without explicit cross-navigation assertions.

**Product integrity** targets `problem_user`, who is known to receive corrupted data from the backend — duplicate images and method-call strings leaking into product text. These assertions define what correct data looks like so regressions are caught automatically.

**Visual integrity** targets `visual_user`, who experiences price mutation on navigation. Collecting prices before and after each navigation and comparing them with deep equality makes the bug unambiguous and reproducible.

## How the suite is structured

- **Keyword-driven resource files** — all selectors and interactions live in `resources/`. Tests never touch raw locators directly.
- **`common.resource`** — imports Browser Library, defines suite/test setup and teardown. Login is performed in each test's setup keyword so the acting user is visible at a glance.
- **`TEST_USER` env var** — integrity tests read the env var via `Get Environment Variable    TEST_USER    default=standard_user` in the suite setup, making it possible to run the same test file against any user from the command line without touching code.
- **No fixed sleeps** — every wait is driven by Browser Library's built-in retry mechanisms (`Wait For Elements State`, `Get Text` with assertion operators).
- **`timeout=5s`** — set on the Browser Library import in `common.resource`. Deliberately low: `performance_glitch_user` exceeds this on login, which surfaces the slow-response bug as a timeout failure rather than a slow-but-passing test.
- **Failing tests = bug reports** — tests for `problem_user` and `visual_user` are written against a healthy-site contract. A test failure is a structured, reproducible bug report, not a test error.
