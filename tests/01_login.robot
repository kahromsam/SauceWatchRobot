*** Settings ***
Resource        ../resources/login_keywords.resource
Resource        ../resources/inventory_keywords.resource
Suite Setup     Suite Setup Keyword
Suite Teardown  Suite Teardown Keyword
Test Setup      Test Setup Keyword
Test Teardown   Take Screenshot On Failure

*** Test Cases ***
Active User Can Log In And Land On Inventory Page
    # The user selected by TEST_USER (default: standard_user) logs in and lands on /inventory.html
    Navigate To Login Page
    Login As    ${ACTIVE_USER}    ${SHARED_PASSWORD}
    Inventory Page Should Be Open
    ${url}=    Get Url
    Should Match Regexp    ${url}    /inventory\\.html$

Locked Out User Sees Error And Cannot Log In
    Navigate To Login Page
    Login As    ${LOCKED_USER}    ${SHARED_PASSWORD}
    Error Message Should Be Visible
    Error Message Should Contain    Epic sadface: Sorry, this user has been locked out.
