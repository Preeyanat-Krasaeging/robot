*** Settings ***
Library    SeleniumLibrary
Resource   resource.robot

*** Test Cases ***
Add Product To Cart
Open Browser    https://www.saucedemo.com/    chrome
Maximize Browser Window

```
# Login
Input Text    id=user-name    standard_user
Input Text    id=password     secret_sauce
Click Button  id=login-button

# Verify login success
Page Should Contain    Products

# Add product to cart
Click Button    id=add-to-cart-sauce-labs-backpack

# Verify cart badge = 1
Element Should Contain    class=shopping_cart_badge    1

# Open cart
Click Element    class=shopping_cart_link

# Verify product in cart
Page Should Contain    Sauce Labs Backpack

Close Browser
```
