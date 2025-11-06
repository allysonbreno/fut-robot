*** Settings ***
Documentation     Cenários de teste para funcionalidade de Cadastro
...               Exemplos de testes usando Page Object Pattern
Resource          ../resources/keywords/login_keywords.robot
Resource          ../config/settings.robot

Suite Setup       Log    Iniciando Suite de Testes de Cadastro
Suite Teardown    Log    Finalizando Suite de Testes de Cadastro
Test Setup        Configurar Timeout Geral
Test Teardown     Finalizar Teste

*** Test Cases ***
CT001 - Valida tela de cadastro
    [Documentation]    Valida se a tela de cadastro está acessível e carregada corretamente
    [Tags]    cadastro    smoke
    Dado que acesso a página da futbots
    E acesso a pagina de login
    E clico no botão de cadastre-se
    Entao valido a tela de cadastro

*** Keywords ***
Configurar Timeout Geral
    [Documentation]    Configura o timeout padrão para todos os comandos do Browser Library
    Set Browser Timeout    ${TIMEOUT}
