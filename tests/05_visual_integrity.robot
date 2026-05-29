*** Settings ***
# Assertions reflect what a HEALTHY site should look like.
# Failing tests are bug reports, not test errors.
# Run as: set TEST_USER=visual_user && robot tests/05_visual_integrity.robot
Resource        ../resources/login_keywords.resource
Resource        ../resources/inventory_keywords.resource
Suite Setup     Suite Setup Keyword
Suite Teardown  Suite Teardown Keyword
Test Setup      Visual Test Setup
Test Teardown   Take Screenshot On Failure

*** Test Cases ***
Product Prices Are Stable Across Navigation
    # Capture baseline prices on the inventory page
    ${prices_before}=    Get All Product Prices

    # Navigate to the cart and back — prices must not change
    Navigate To Cart
    Go Back
    Inventory Page Should Be Open
    ${prices_after_cart}=    Get All Product Prices
    Lists Should Be Equal    ${prices_after_cart}    ${prices_before}
    ...    Prices changed after visiting the cart

    # Navigate to the About page (external) and back — prices must still not change
    Navigate To About Page
    Go Back
    Inventory Page Should Be Open
    ${prices_after_about}=    Get All Product Prices
    Lists Should Be Equal    ${prices_after_about}    ${prices_before}
    ...    Prices changed after visiting the About page

Cart Icon And Burger Menu Are Visible
    Cart Icon Should Be Visible
    Burger Menu Should Be Visible

Cart Icon Is Positioned Inside The Page Header
    # visual_user can move the cart icon outside the header — existence alone is not enough
    ${in_header}=    Evaluate JavaScript    ${EMPTY}
    ...    () => { const cart = document.querySelector('[data-test="shopping-cart-link"]'); const header = document.querySelector('.primary_header'); if (!cart || !header) return false; const c = cart.getBoundingClientRect(); const h = header.getBoundingClientRect(); return c.top >= h.top && c.bottom <= h.bottom && c.left >= h.left && c.right <= h.right; }
    Should Be True    ${in_header}    Cart icon has moved outside the page header

Burger Menu Icon Is Not Rotated
    # visual_user applies transform: rotate() to img.bm-icon inside the burger button.
    # matrix(a, b, c, d, tx, ty): b = sin(angle). Non-zero means the icon is rotated.
    ${sin_angle}=    Evaluate JavaScript    ${EMPTY}
    ...    () => { const icon = document.querySelector('.bm-burger-button img.bm-icon'); if (!icon) return 0; const t = getComputedStyle(icon).transform; if (!t || t === 'none') return 0; const match = t.match(/matrix\(([^)]+)\)/); if (!match) return 0; const values = match[1].split(',').map(Number); return Math.abs(values[1]); }
    Should Be True    ${sin_angle} < 0.01
    ...    Burger menu icon is rotated (sin of angle = ${sin_angle})

*** Keywords ***
Visual Test Setup
    Test Setup Keyword
    Login As    ${ACTIVE_USER}    ${SHARED_PASSWORD}
    Inventory Page Should Be Open
