*** Settings ***
Resource    common.resource

*** Keywords ***
Fill Checkout Info
    [Arguments]    ${first}    ${last}    ${zip}
    Fill Text    [data-test="firstName"]    ${first}
    Fill Text    [data-test="lastName"]     ${last}
    Fill Text    [data-test="postalCode"]   ${zip}

Continue Checkout
    Click    [data-test="continue"]

Finish Order
    Click    [data-test="finish"]

Checkout Error Should Be Visible
    Wait For Elements State    [data-test="error"]    visible

Checkout Error Should Not Be Visible
    Wait For Elements State    [data-test="error"]    hidden

Order Summary Should Be Visible
    Wait For Elements State
    ...    xpath=//*[@data-test="title" and contains(.,"Checkout: Overview")]
    ...    visible

Order Confirmation Should Be Visible
    Wait For Elements State    xpath=//h2[normalize-space()='Thank you for your order!']    visible
