*** Settings ***
# timeout=5s matches playwright.config.ts actionTimeout: 5000.
# This makes performance_glitch_user fail on the login wait — intentional bug detection.
# auto_closing_level=TEST closes the page and context automatically after each test.
Library     Browser         timeout=5s    auto_closing_level=TEST
Library     Collections
Library     OperatingSystem
Resource    variables.robot

*** Keywords ***
Suite Setup Keyword
    # Reads TEST_USER env var; falls back to standard_user if not set.
    ${user}=    Get Environment Variable    TEST_USER    default=standard_user
    Set Global Variable    ${ACTIVE_USER}    ${user}
    ${headless}=    Convert To Boolean    ${HEADLESS}
    New Browser    ${BROWSER}    headless=${headless}    slowMo=${SLOWMO}

Suite Teardown Keyword
    Close Browser

Test Setup Keyword
    New Context    baseURL=${BASE_URL}
    New Page       ${BASE_URL}

Take Screenshot On Failure
    Run Keyword If Test Failed    Take Screenshot
