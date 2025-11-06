*** Settings ***
Documentation     Page Object da página de Cadastro
...               Contém todas as ações específicas da página de cadastro
Resource          ../locators/register_locators.robot
Resource          ../../config/settings.robot
Library           Browser

*** Keywords ***
Acessar Página De Cadastro
    [Documentation]    Valida se a página de cadastro está carregada
    Wait For Elements State    ${REGISTER_PAGE_TITLE}    visible

Preencher Campo Nome
    [Documentation]    Preenche o campo de nome
    [Arguments]        ${nome}
    Fill Text          ${REGISTER_INPUT_NOME}    ${nome}

Preencher Campo Email
    [Documentation]    Preenche o campo de email
    [Arguments]        ${email}
    Fill Text          ${REGISTER_INPUT_EMAIL}    ${email}

Preencher Campo Telefone
    [Documentation]    Preenche o campo de telefone
    [Arguments]        ${telefone}
    Fill Text          ${REGISTER_INPUT_TELEFONE}    ${telefone}

Preencher Campo Senha Cadastro
    [Documentation]    Preenche o campo de senha do cadastro
    [Arguments]        ${senha}
    Fill Secret        ${REGISTER_INPUT_SENHA}    ${senha}

Clicar Em Botão Cadastre-se
    [Documentation]    Clica no botão de cadastrar
    Click              ${REGISTER_BUTTON}

Validar Página De Cadastro Está Carregada
    [Documentation]    Valida se todos os elementos principais estão visíveis
    Wait For Elements State    ${REGISTER_INPUT_NOME}        visible
    Wait For Elements State    ${REGISTER_INPUT_EMAIL}       visible
    Wait For Elements State    ${REGISTER_INPUT_TELEFONE}    visible
    Wait For Elements State    ${REGISTER_INPUT_SENHA}       visible
    Wait For Elements State    ${REGISTER_BUTTON_SUBMIT}     visible
