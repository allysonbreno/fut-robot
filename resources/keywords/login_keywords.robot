*** Settings ***
Documentation     Keywords de alto nível para funcionalidades de Login
...               Agrupa ações do Page Object em steps de teste
Resource          ../pages/login_page.robot
Resource          register_keywords.robot
Resource          ../../config/settings.robot

*** Keywords ***
Dado que acesso a página da futbots
    [Documentation]    Step: Acessa a página principal da FutBots
    Configurar Browser
    Acessar Página Principal

E acesso a pagina de login
    [Documentation]    Step: Clica no botão Entrar da página principal
    Navegar para a pagina de login

Entao valido a pagina de login
    [Documentation]    Step: Valida que a página de login está carregada
    Validar Página De Login Está Carregada

# Keywords de Teardown
Finalizar Teste
    [Documentation]    Finaliza o teste fechando o browser
    Tirar Screenshot Com Nome    final
    Fechar Browser
