*** Settings ***
Documentation     Page Object da página de Login
...               Contém todas as ações específicas da página de login
Resource          ../locators/login_locators.robot
Resource          ../../config/settings.robot
Library           Browser

*** Keywords ***
Acessar Página Principal
    [Documentation]    Navega até a página principal da FutBots
    Go To              ${BASE_URL}
    Wait For Elements State    ${HOME_BUTTON_ENTRAR}    visible

Navegar para a pagina de login
    [Documentation]    Navega até a página de login 
    Go to              ${LOGIN_URL}

Clicar Botão Entrar
    [Documentation]    Clica no botão Entrar da página principal
    Wait For Elements State    ${HOME_BUTTON_ENTRAR}    visible
    Click              ${HOME_BUTTON_ENTRAR}

Preencher Campo Username
    [Documentation]    Preenche o campo de username
    [Arguments]        ${username}
    Fill Text          ${LOGIN_INPUT_USERNAME}    ${username}

Preencher Campo Password
    [Documentation]    Preenche o campo de password
    [Arguments]        ${password}
    Fill Secret        ${LOGIN_INPUT_PASSWORD}    ${password}

Clicar Em Botão Login
    [Documentation]    Clica no botão de login
    Click              ${LOGIN_BUTTON_SUBMIT}

Validar Página De Login Está Carregada
    [Documentation]    Valida se todos os elementos principais estão visíveis
    Wait For Elements State    ${LOGIN_INPUT_USERNAME}       visible
    Wait For Elements State    ${LOGIN_INPUT_PASSWORD}       visible
    Wait For Elements State    ${LOGIN_BUTTON_SUBMIT}        visible
