*** Settings ***
# Assertions reflect what a HEALTHY site should look like.
# Failing tests are bug reports, not test errors.
# Run as: set TEST_USER=problem_user  && robot tests/04_product_integrity.robot
# Run as: set TEST_USER=visual_user   && robot tests/04_product_integrity.robot
Resource        ../resources/login_keywords.resource
Resource        ../resources/inventory_keywords.resource
Suite Setup     Suite Setup Keyword
Suite Teardown  Suite Teardown Keyword
Test Setup      Product Test Setup
Test Teardown   Take Screenshot On Failure

*** Test Cases ***
Product Images Are All Unique
    # Each product should display its own image — not the same placeholder repeated
    ${srcs}=      Get All Product Image Sources
    ${unique}=    Evaluate    len(set($srcs))
    ${total}=     Get Length    ${srcs}
    Should Be Equal As Integers    ${unique}    ${total}
    ...    Not all product images are unique: ${srcs}

Product Titles Do Not Contain Raw Code Artefacts
    # word() anywhere in a title is a method-call leaking from code into product data
    ${titles}=    Get All Product Titles
    FOR    ${title}    IN    @{titles}
        Should Not Match Regexp    ${title}    \\w\\(\\)
        ...    Suspicious title: "${title}"
    END

Product Descriptions Do Not Contain Raw Code Artefacts
    ${descs}=    Get All Product Descriptions
    FOR    ${desc}    IN    @{descs}
        Should Not Match Regexp    ${desc}    \\w\\(\\)
        ...    Suspicious description: "${desc}"
    END

Product Title Text Is Left Aligned
    # visual_user adds class "align_right" to some titles — any non-left/start alignment is a bug
    ${results}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item')).map((card, i) => { const title = card.querySelector('.inventory_item_name'); if (!title) return {index: i, align: 'start'}; return {index: i, align: getComputedStyle(title).textAlign}; })
    FOR    ${r}    IN    @{results}
        Should Match Regexp    ${r}[align]    ^(left|start)$
        ...    Card ${r}[index] title has unexpected alignment "${r}[align]"
    END

Product Descriptions Do Not Overflow Outside Their Card
    ${overflows}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item')).map((card) => { const desc = card.querySelector('.inventory_item_desc'); if (!desc) return false; return desc.getBoundingClientRect().bottom > card.getBoundingClientRect().bottom; })
    ${index}=    Set Variable    ${0}
    FOR    ${overflow}    IN    @{overflows}
        Should Not Be True    ${overflow}    Card ${index} description overflows its container
        ${index}=    Evaluate    $index + 1
    END

Every Add To Cart Button Works And Updates The Cart Badge
    # Click every product's Add to cart button and verify the badge increments
    # and the button switches to Remove. problem_user has broken buttons — those will fail here.
    ${titles}=    Get All Product Titles
    ${count}=     Set Variable    ${0}
    FOR    ${title}    IN    @{titles}
        Add Product To Cart    ${title}
        ${count}=      Evaluate    $count + 1
        Cart Badge Should Show    ${count}
        Wait For Elements State
        ...    xpath=//div[contains(@class,'inventory_item') and contains(.,'${title}')]//button[normalize-space()='Remove']
        ...    visible
    END

Add To Cart Buttons Are Within Their Product Card
    # A button rendered outside its card boundaries is a layout bug (visible on visual_user)
    ${overflows}=    Evaluate JavaScript    ${EMPTY}
    ...    () => Array.from(document.querySelectorAll('.inventory_item')).map((card) => { const btn = card.querySelector('button'); if (!btn) return false; const b = btn.getBoundingClientRect(); const c = card.getBoundingClientRect(); return b.bottom > c.bottom || b.top < c.top || b.right > c.right || b.left < c.left; })
    ${index}=    Set Variable    ${0}
    FOR    ${overflow}    IN    @{overflows}
        Should Not Be True    ${overflow}    Card ${index} button is outside its product card
        ${index}=    Evaluate    $index + 1
    END

*** Keywords ***
Product Test Setup
    Test Setup Keyword
    Login As    ${ACTIVE_USER}    ${SHARED_PASSWORD}
    Inventory Page Should Be Open
