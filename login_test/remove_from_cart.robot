*** Settings ***
Library    SeleniumLibrary
Resource   resource.robot

*** Test Cases ***
Remove Product From Cart
Open Browser    https://www.saucedemo.com/    chrome
Maximize Browser Window

```
# Login
Input Text    id=user-name    standard_user
Input Text    id=password     secret_sauce
Click Button  id=login-button

# Verify login success
Page Should Contain    Products

# Add product first
Click Button    id=add-to-cart-sauce-labs-backpack

# Verify cart badge = 1
Element Should Contain    class=shopping_cart_badge    1

# Remove product
Click Button    id=remove-sauce-labs-backpack

# Verify cart badge disappears
Element Should Not Be Visible    class=shopping_cart_badge

Close Browser
```
