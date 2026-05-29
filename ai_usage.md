# AI Usage

## Original Playwright suite (2026-05-14)

I used Claude (claude.ai) for test planning and Claude Code (VS Code extension) for TypeScript implementation.

**What I did:**
- Manually explored saucedemo.com across all 6 user types and documented every bug and behavioral difference
- Defined the entire test scope — which users, features, and risks to cover and why
- Made all architectural decisions: Page Object Model, custom fixtures, TEST_USER pattern, intentional 5s actionTimeout to expose the performance bug
- Directed Claude Code step by step, caught incorrect implementations, and specified fixes
- Ran every test in Playwright UI mode and visually verified results against expected behavior
- Wrote the test plan based on my own observations

**What AI did:**
- Translated my decisions and specifications into TypeScript syntax
- Provided Playwright API knowledge during implementation

---

## Robot Framework conversion (2026-05-29)

I used Claude Code (VS Code extension) to convert the entire Playwright suite to Robot Framework + Browser Library.

**What I did:**
- Directed the conversion strategy and approved the plan before implementation
- Ran each test iteration and pasted results back for diagnosis
- Made decisions on tool trade-offs (RF vs Playwright, headed mode, debugging options)

**What AI did:**
- Read the full Playwright codebase and produced a conversion plan
- Implemented all resource files and test files
- Diagnosed and fixed all failures across multiple iterations:
  - `%{VAR:default}` not supported in Variables section → `Get Environment Variable` in Suite Setup
  - `--variable` passes strings not booleans → `Convert To Boolean`
  - Missing `Library    OperatingSystem` for `Get Environment Variable`
  - `#react-burger-menu-btn` parsed as RF comment → `css=#react-burger-menu-btn`
  - Cart XPath matching child `cart_item_label` → scoped to `@data-test='inventory-item'`
  - Duplicate keyword `Cart Badge Should Not Be Visible` across two resource files
  - `Set Variable    0` creates string not integer → `Set Variable    ${0}`
- Verified final RF results match Playwright baseline exactly (15 pass / 2 fail)
