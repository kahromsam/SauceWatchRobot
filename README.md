# SauceWatch

Robot Framework + Browser Library end-to-end test suite for [saucedemo.com](https://www.saucedemo.com).

---

## Prerequisites

- **Python 3.8 or later** — [python.org](https://python.org)

---

## Setup

```powershell
# 1. Install Robot Framework and Browser Library
pip install -r requirements.txt

# 2. Download Playwright browsers (run once after install)
python -m Browser.entry init
```

---

## Quick start

```powershell
python -m robot tests/
```

Runs all 17 tests as `standard_user`. Results are written to `log.html` and `report.html` in the current directory.

---

## Running tests

### Run a specific file

```powershell
python -m robot tests/01_login.robot
python -m robot tests/02_checkout.robot
python -m robot tests/03_cart.robot
python -m robot tests/04_product_integrity.robot
python -m robot tests/05_visual_integrity.robot
```

### Run as a specific user (Windows PowerShell)

```powershell
$env:TEST_USER="problem_user"; python -m robot tests/04_product_integrity.robot
$env:TEST_USER="visual_user";  python -m robot tests/05_visual_integrity.robot
$env:TEST_USER="performance_glitch_user"; python -m robot tests/
```

Valid values: `standard_user`, `locked_out_user`, `problem_user`, `visual_user`, `performance_glitch_user`.

### Run headed (browser visible)

```powershell
python -m robot --variable HEADLESS:False tests/
```

### Run in slow motion

```powershell
python -m robot --variable HEADLESS:False --variable SLOWMO:1000 tests/
```

---

## Expected results

| Test file | User | Expected outcome |
|---|---|---|
| `01_login.robot` | `standard_user` / `locked_out_user` | All pass |
| `02_checkout.robot` | `standard_user` | All pass |
| `03_cart.robot` | `standard_user` | All pass |
| `04_product_integrity.robot` | `standard_user` | 2 fail — code artefacts in product data affect all users |
| `04_product_integrity.robot` | `problem_user` | More failures — exposes image and button bugs |
| `05_visual_integrity.robot` | `visual_user` | Fails — exposes price mutation, cart icon displacement, and burger icon rotation bugs |
| Any file | `performance_glitch_user` | Fails — login exceeds the 5 s `timeout` set in `common.resource`, exposing a slow-login performance bug |

### Screenshots on failure

Browser Library saves a screenshot automatically on any failed test, written to the current directory alongside `log.html`.

---

## Documentation

| File | Purpose |
|---|---|
| [`test_design.md`](test_design.md) | Key features and risks covered, and the reasoning behind test selection |
| [`test_plan.md`](test_plan.md) | Full bug report table — every defect found, which user triggers it, and which test detects it |
| [`ai_usage.md`](ai_usage.md) | How AI was used during development |

---

## Development time

Original Playwright suite: **2 hours 25 minutes** (2026-05-14).
Robot Framework conversion: **1 session** (2026-05-29).
