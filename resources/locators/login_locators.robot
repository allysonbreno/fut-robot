*** Settings ***
Documentation     Locators da página de Login
...               Centraliza todos os seletores dos elementos da página

*** Variables ***
# Página inicial
${HOME_BUTTON_ENTRAR}        //button[.='Entrar']

# Inputs de login
${LOGIN_INPUT_USERNAME}      id=email
${LOGIN_INPUT_PASSWORD}      id=senha
${LOGIN_BUTTON_SUBMIT}       //button[@type='submit'][.='Login']

