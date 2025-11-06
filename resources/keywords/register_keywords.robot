*** Settings ***
Documentation     Keywords de alto nível para funcionalidades de Cadastro
...               Agrupa ações do Page Object em steps de teste
Resource          ../pages/register_page.robot
Resource          ../../config/settings.robot

*** Keywords ***
Entao valido a tela de cadastro
    [Documentation]    Step: Valida que a página de cadastro está carregada
    Validar Página De Cadastro Está Carregada

E preencho os dados de cadastro
    [Documentation]    Step: Preenche todos os campos do formulário de cadastro
    [Arguments]        ${nome}    ${email}    ${telefone}    ${senha}
    Preencher Campo Nome        ${nome}
    Preencher Campo Email       ${email}
    Preencher Campo Telefone    ${telefone}
    Preencher Campo Senha Cadastro    ${senha}

E preencho o nome com
    [Documentation]    Step: Preenche o campo nome
    [Arguments]        ${nome}
    Preencher Campo Nome    ${nome}

E preencho o email com
    [Documentation]    Step: Preenche o campo email
    [Arguments]        ${email}
    Preencher Campo Email    ${email}

E preencho o telefone com
    [Documentation]    Step: Preenche o campo telefone
    [Arguments]        ${telefone}
    Preencher Campo Telefone    ${telefone}

E preencho a senha com
    [Documentation]    Step: Preenche o campo senha
    [Arguments]        ${senha}
    Preencher Campo Senha Cadastro    ${senha}

E clico no botão de cadastre-se
    [Documentation]    Step: Clica no botão de cadastrar
    Clicar Em Botão Cadastre-se

