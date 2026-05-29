*** Settings ***
Resource    common.resource

*** Keywords ***
Inventory Page Should Be Open
    Wait For Elements State    [data-test="title"]    visible

Add Product To Cart
    [Arguments]    ${product_name}
    Click    xpath=//div[contains(@class,'inventory_item') and contains(.,'${product_name}')]//button[normalize-space()='Add to cart']

Remove Product From Inventory
    [Arguments]    ${product_name}
    Click    xpath=//div[contains(@class,'inventory_item') and contains(.,'${product_name}')]//button[normalize-space()='Remove']

Sort Products By
    [Arguments]    ${option}
    Select Options By    [data-test="product-sort-container"]    value    ${option}

Get First Product Name
    ${name}=    Evaluate JavaScript    ${EMPTY}
    ...    () => document.querySelector('.inventory_item_name').innerText.trim()
    RETURN    ${name}

Get All Product Titles
    ${titles}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item_name')).map(el => el.innerText.trim())
    RETURN    ${titles}

Get All Product Prices
    ${prices}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item_price')).map(el => el.innerText.trim())
    RETURN    ${prices}

Get All Product Descriptions
    ${descs}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item_desc')).map(el => el.innerText.trim())
    RETURN    ${descs}

Get All Product Image Sources
    ${srcs}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item img')).map(el => el.getAttribute('src'))
    RETURN    ${srcs}

Cart Badge Should Show
    [Arguments]    ${count}
    ${expected}=    Convert To String    ${count}
    Get Text    [data-test="shopping-cart-badge"]    ==    ${expected}

Navigate To Cart
    Click    [data-test="shopping-cart-link"]

Open Burger Menu
    Click    css=#react-burger-menu-btn

Navigate To About Page
    Open Burger Menu
    Click    xpath=//a[normalize-space()='About']

Cart Icon Should Be Visible
    Wait For Elements State    [data-test="shopping-cart-link"]    visible

Burger Menu Should Be Visible
    Wait For Elements State    css=#react-burger-menu-btn    visible
