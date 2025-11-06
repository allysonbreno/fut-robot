*** Settings ***
Documentation     Cenários de teste para funcionalidade de Login
...               Exemplos de testes usando Page Object Pattern
Resource          ../resources/keywords/login_keywords.robot
Resource          ../config/settings.robot

Suite Setup       Log    Iniciando Suite de Testes de Login
Suite Teardown    Log    Finalizando Suite de Testes de Login
Test Setup        Configurar Timeout Geral
Test Teardown     Finalizar Teste

*** Test Cases ***
CT001 - Valida tela inicial futbots
    [Documentation]    Valida se a página inicial da futbots carrega corretamente
    [Tags]    login    smoke
    Dado que acesso a página da futbots

CT002 - Valida tela de login
    [Documentation]    Valida se a tela de login é acessível e está carregada
    [Tags]    login    smoke
    Dado que acesso a página da futbots
    E acesso a pagina de login
    Entao valido a pagina de login

*** Keywords ***
Configurar Timeout Geral
    [Documentation]    Configura o timeout padrão para todos os comandos do Browser Library
    Set Browser Timeout    ${TIMEOUT}
