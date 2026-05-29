*** Settings ***
Resource    common.resource

*** Keywords ***
Navigate To Login Page
    Go To    ${BASE_URL}

Login As
    [Arguments]    ${username}    ${password}
    Fill Text    [data-test="username"]    ${username}
    Fill Text    [data-test="password"]    ${password}
    Click        [data-test="login-button"]

Error Message Should Be Visible
    Wait For Elements State    [data-test="error"]    visible

Get Error Message Text
    ${text}=    Get Text    [data-test="error"]
    RETURN    ${text}

Error Message Should Contain
    [Arguments]    ${expected}
    ${text}=    Get Error Message Text
    Should Contain    ${text}    ${expected}
