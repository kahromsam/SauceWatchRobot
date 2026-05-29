*** Settings ***
Resource        ../resources/login_keywords.resource
Resource        ../resources/inventory_keywords.resource
Resource        ../resources/cart_keywords.resource
Suite Setup     Suite Setup Keyword
Suite Teardown  Suite Teardown Keyword
Test Setup      Cart Test Setup
Test Teardown   Take Screenshot On Failure

*** Test Cases ***
All Sort Options Produce The Correct Order
    # A-Z: titles must be in ascending alphabetical order
    Sort Products By    az
    ${titles_az}=    Get All Product Titles
    ${sorted_az}=    Evaluate    sorted($titles_az)
    Lists Should Be Equal    ${titles_az}    ${sorted_az}

    # Z-A: "Test.allTheThings() T-Shirt (Red)" should be first — starts with T
    Sort Products By    za
    ${first_za}=    Get First Product Name
    ${first_char}=    Evaluate    $first_za[0].upper()
    Should Be Equal    ${first_char}    T

    # Price low→high: numeric values must be non-decreasing
    Sort Products By    lohi
    ${price_texts}=    Get All Product Prices
    ${prices_lohi}=    Evaluate    [float(p.replace('$', '')) for p in $price_texts]
    ${sorted_lohi}=    Evaluate    sorted($prices_lohi)
    Lists Should Be Equal    ${prices_lohi}    ${sorted_lohi}

    # Price high→low: numeric values must be non-increasing
    Sort Products By    hilo
    ${price_texts}=    Get All Product Prices
    ${prices_hilo}=    Evaluate    [float(p.replace('$', '')) for p in $price_texts]
    ${sorted_hilo}=    Evaluate    sorted($prices_hilo, reverse=True)
    Lists Should Be Equal    ${prices_hilo}    ${sorted_hilo}

Cart Persists Across Sorting And Navigation And Item Can Be Removed
    # Add a product and confirm the badge appears
    Add Product To Cart    ${PRODUCT_1}
    Cart Badge Should Show    1

    # Sort Z-A — badge must survive reorder
    Sort Products By    za
    Cart Badge Should Show    1

    # Navigate to the About page (external) and back — badge must still be there
    Navigate To About Page
    Go Back
    Inventory Page Should Be Open
    Cart Badge Should Show    1

    # Visit the cart and confirm the product is there
    Navigate To Cart
    Cart Should Contain    ${PRODUCT_1}

    # Remove the product and confirm the cart is empty
    Remove From Cart    ${PRODUCT_1}
    Cart Should Be Empty
    Cart Badge Should Not Be Visible

*** Keywords ***
Cart Test Setup
    Test Setup Keyword
    Login As    ${ACTIVE_USER}    ${SHARED_PASSWORD}
    Inventory Page Should Be Open
