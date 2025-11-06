*** Settings ***
Documentation     Page Object da página Home
...               Contém todas as ações específicas da página inicial da FutBots
Resource          ../locators/home_locators.robot
Resource          ../../config/settings.robot
Library           Browser

*** Keywords ***
Acessar Página Home FutBots
    [Documentation]    Navega até a página principal da FutBots
    Go To              ${BASE_URL}
    Wait For Elements State    ${HOME_PAGE_TITLE}    visible
    Wait For Elements State    ${HOME_PAGE_TITLE_SPAN}    visible

Clicar Menu Inicio
    [Documentation]    Clica no menu Início
    Click              ${HOME_MENU_INICIO}

Clicar Menu Funcionalidades
    [Documentation]    Clica no menu Funcionalidades
    Click              ${HOME_MENU_FUNCIONALIDADES}

Clicar Menu Casos De Uso
    [Documentation]    Clica no menu Casos de uso
    Click              ${HOME_MENU_CASOS_DE_USO}

Clicar Menu Planos
    [Documentation]    Clica no menu Planos
    Click              ${HOME_MENU_PLANOS}

Clicar Menu Blog
    [Documentation]    Clica no menu Blog
    Click              ${HOME_MENU_BLOG}

Clicar Menu FAQ
    [Documentation]    Clica no menu FAQ
    Click              ${HOME_MENU_FAQ}

Clicar Menu Sobre Nos
    [Documentation]    Clica no menu Sobre nós
    Click              ${HOME_MENU_SOBRE_NOS}

Validar Página Inicio Carregada
    [Documentation]    Valida se a página inicial está carregada
    Wait For Elements State    ${HOME_PAGE_TITLE}    visible

Validar Página Funcionalidades Carregada
    [Documentation]    Valida se a página de funcionalidades está carregada
    Wait For Elements State    ${FUNCIONALIDADES_PAGE_TITLE}    visible

Validar Página Casos De Uso Carregada
    [Documentation]    Valida se a página de casos de uso está carregada
    Wait For Elements State    ${CASOS_USO_PAGE_TITLE}    visible

Validar Página Planos Carregada
    [Documentation]    Valida se a página de planos está carregada
    Wait For Elements State    ${PLANOS_PAGE_TITLE}    visible

Validar Página Blog Carregada
    [Documentation]    Valida se a página de blog está carregada
    Wait For Elements State    ${BLOG_PAGE_TITLE}    visible

Validar Página FAQ Carregada
    [Documentation]    Valida se a página de FAQ está carregada
    Wait For Elements State    ${FAQ_PAGE_TITLE}    visible

Validar Página Sobre Nos Carregada
    [Documentation]    Valida se a página sobre nós está carregada
    Wait For Elements State    ${SOBRE_NOS_PAGE_TITLE}    visible
