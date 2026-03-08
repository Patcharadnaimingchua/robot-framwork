*** Settings ***
Library     SeleniumLibrary
Resource    resource.robot
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

*** Test Cases ***
Add Product To Cart
    Go To Login Page
    Input Username    ${VALID USER}
    Input Password    ${VALID PASSWORD}
    Submit Credentials
    Welcome Page Should Be Open
    Click Button    id=add-to-cart-sauce-labs-bike-light
    Element Text Should Be    class=shopping_cart_badge    1

Open Cart Page
    Go To Login Page
    Input Username    ${VALID USER}
    Input Password    ${VALID PASSWORD}
    Submit Credentials
    Welcome Page Should Be Open
    Click Element    class=shopping_cart_link
    Location Should Contain    cart.html