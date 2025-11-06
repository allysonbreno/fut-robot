*** Settings ***
Documentation     Cenários de teste para validação de carregamento das páginas da Home
...               Testes de navegação e carregamento de telas
Resource          ../resources/keywords/home_keywords.robot
Resource          ../config/settings.robot

Suite Setup       Log    Iniciando Suite de Testes de Home
Suite Teardown    Log    Finalizando Suite de Testes de Home
Test Setup        Configurar Timeout Geral
Test Teardown     Finalizar Teste Home

*** Test Cases ***
CT001 - Valida carregamento da página Inicio
    [Documentation]    Valida se a página inicial da FutBots carrega corretamente
    [Tags]    home    smoke    inicio
    Dado que acesso a página inicial da FutBots
    Entao valido a página Inicio carregada

CT002 - Valida carregamento da página Funcionalidades
    [Documentation]    Valida se a página de Funcionalidades carrega ao clicar no menu
    [Tags]    home    smoke    funcionalidades
    Dado que acesso a página inicial da FutBots
    E clico no menu Funcionalidades
    Entao valido a página Funcionalidades carregada

CT003 - Valida carregamento da página Casos de uso
    [Documentation]    Valida se a página de Casos de uso carrega ao clicar no menu
    [Tags]    home    smoke    casos-uso
    Dado que acesso a página inicial da FutBots
    E clico no menu Casos de uso
    Entao valido a página Casos de uso carregada

CT004 - Valida carregamento da página Planos
    [Documentation]    Valida se a página de Planos carrega ao clicar no menu
    [Tags]    home    smoke    planos
    Dado que acesso a página inicial da FutBots
    E clico no menu Planos
    Entao valido a página Planos carregada

CT005 - Valida carregamento da página Blog
    [Documentation]    Valida se a página de Blog carrega ao clicar no menu
    [Tags]    home    smoke    blog
    Dado que acesso a página inicial da FutBots
    E clico no menu Blog
    Entao valido a página Blog carregada

CT006 - Valida carregamento da página FAQ
    [Documentation]    Valida se a página de FAQ carrega ao clicar no menu
    [Tags]    home    smoke    faq
    Dado que acesso a página inicial da FutBots
    E clico no menu FAQ
    Entao valido a página FAQ carregada

CT007 - Valida carregamento da página Sobre nos
    [Documentation]    Valida se a página Sobre nós carrega ao clicar no menu
    [Tags]    home    smoke    sobre-nos
    Dado que acesso a página inicial da FutBots
    E clico no menu Sobre nos
    Entao valido a página Sobre nos carregada

*** Keywords ***
Configurar Timeout Geral
    [Documentation]    Configura o timeout padrão para todos os comandos do Browser Library
    Set Browser Timeout    ${TIMEOUT}
