*** Settings ***
Resource        ../resources/login_keywords.resource
Resource        ../resources/inventory_keywords.resource
Resource        ../resources/cart_keywords.resource
Resource        ../resources/checkout_keywords.resource
Suite Setup     Suite Setup Keyword
Suite Teardown  Suite Teardown Keyword
Test Setup      Checkout Test Setup
Test Teardown   Take Screenshot On Failure

*** Test Cases ***
Checkout Form Requires First Name Last Name And Zip Code
    Add Product To Cart    ${PRODUCT_1}
    Navigate To Cart
    Proceed To Checkout

    # Empty form must show an error
    Continue Checkout
    Checkout Error Should Be Visible

    # First name only must still show an error
    Fill Checkout Info    Ismo    ${EMPTY}    ${EMPTY}
    Continue Checkout
    Checkout Error Should Be Visible

    # First + last but no zip must still show an error
    Fill Checkout Info    Ismo    Laitela    ${EMPTY}
    Continue Checkout
    Checkout Error Should Be Visible

    # All three fields filled — error clears and form advances to overview
    Fill Checkout Info    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Continue Checkout
    Checkout Error Should Not Be Visible
    Order Summary Should Be Visible

Full Checkout Flow Completes With Valid Shipping Info
    Add Product To Cart    ${PRODUCT_1}
    Navigate To Cart
    Cart Should Contain    ${PRODUCT_1}
    Proceed To Checkout
    Fill Checkout Info    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Continue Checkout
    Order Summary Should Be Visible
    Finish Order
    Order Confirmation Should Be Visible

*** Keywords ***
Checkout Test Setup
    Test Setup Keyword
    Login As    ${ACTIVE_USER}    ${SHARED_PASSWORD}
    Inventory Page Should Be Open
