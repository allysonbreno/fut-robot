*** Settings ***
Documentation     Locators da página de Cadastro
...               Centraliza todos os seletores dos elementos da página de cadastro

*** Variables ***
# Inputs de cadastro
${REGISTER_INPUT_NOME}        id=nome
${REGISTER_INPUT_EMAIL}       id=email
${REGISTER_INPUT_TELEFONE}    id=telefone
${REGISTER_INPUT_SENHA}       id=senha
${REGISTER_BUTTON_SUBMIT}     //button[@type='submit'][.='Cadastrar']
${REGISTER_BUTTON}            //a[@class='underline underline-offset-4'][.='Cadastre-se']

# Validações
${REGISTER_PAGE_TITLE}        text=Crie sua conta
