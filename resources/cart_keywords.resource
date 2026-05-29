*** Settings ***
Resource    common.resource

*** Keywords ***
Cart Should Contain
    [Arguments]    ${product_name}
    Wait For Elements State
    ...    xpath=//div[@data-test='inventory-item' and contains(.,'${product_name}')]
    ...    visible

Cart Should Be Empty
    ${count}=    Get Element Count    .cart_item
    Should Be Equal As Integers    ${count}    0

Remove From Cart
    [Arguments]    ${product_name}
    Click    xpath=//div[@data-test='inventory-item' and contains(.,'${product_name}')]//button[normalize-space()='Remove']

Cart Badge Should Not Be Visible
    Wait For Elements State    [data-test="shopping-cart-badge"]    hidden

Proceed To Checkout
    Click    [data-test="checkout"]
