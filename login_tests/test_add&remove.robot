*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    String
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser
Test Setup        Go To Products Page

*** Variables ***
${URL}           https://www.saucedemo.com/
${BROWSER}       chrome
${USERNAME}      standard_user
${PASSWORD}      secret_sauce
${DELAY}         0.3 seconds

*** Test Cases ***
Scenario: Add 1 item To Cart and Remove It
    Add Item To Cart    Sauce Labs Backpack
    Verify Item Is In Cart    1
    Remove Item From Cart    Sauce Labs Backpack
    Verify Item Is In Cart    0

Scenario: Add 2 items To Cart and Remove Both
    Add Item To Cart    Sauce Labs Backpack
    Add Item To Cart    Sauce Labs Bike Light
    Verify Item Is In Cart    2
    Remove Item From Cart    Sauce Labs Backpack
    Remove Item From Cart    Sauce Labs Bike Light
    Verify Item Is In Cart    0

Scenario: Add 2 items To Cart and Remove 1 Item
    Add Item To Cart    Sauce Labs Backpack
    Add Item To Cart    Sauce Labs Bike Light
    Verify Item Is In Cart    2
    Remove Item From Cart    Sauce Labs Backpack
    Remove Item From Cart    Sauce Labs Bike Light
    Verify Item Is In Cart    0

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Login To Swag Labs

Login To Swag Labs
    Input Text        id:user-name    ${USERNAME}
    Input Password    id:password     ${PASSWORD}
    Click Button      id:login-button

Go To Products Page
    # เผื่อกรณีที่ Test Case ก่อนหน้าทำให้หน้าจอเปลี่ยนไป
    Go To    https://www.saucedemo.com/inventory.html
    Wait Until Element Is Visible    class:title

Add Item To Cart
    [Arguments]    ${item_name}
    # แปลงชื่อ item เป็น lowercase และแทน space ด้วย -
    ${item_id}=    Convert To Lowercase    ${item_name}
    ${item_id}=    Replace String    ${item_id}    ${SPACE}    -
    Click Button    id=add-to-cart-${item_id}

Remove Item From Cart
    [Arguments]    ${item_name}
    # แปลงชื่อ item เป็น lowercase และแทน space ด้วย -
    ${item_id}=    Convert To Lowercase    ${item_name}
    ${item_id}=    Replace String    ${item_id}    ${SPACE}    -
    Click Button    id=remove-${item_id}

Verify Item Is In Cart
    [Arguments]    ${expected_count}
    IF    ${expected_count} == 0
        Page Should Not Contain Element    css=.shopping_cart_badge
    ELSE
        Wait Until Element Is Visible    css=.shopping_cart_badge    timeout=5s
        ${cart_count}=    Get Text    css=.shopping_cart_badge
        Should Be Equal As Numbers    ${cart_count}    ${expected_count}
    END
    


