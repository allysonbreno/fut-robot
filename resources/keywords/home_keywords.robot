*** Settings ***
Documentation     Keywords de alto nível para funcionalidades da Home
...               Agrupa ações do Page Object em steps de teste
Resource          ../pages/home_page.robot
Resource          ../../config/settings.robot

*** Keywords ***
Dado que acesso a página inicial da FutBots
    [Documentation]    Step: Acessa a página principal da FutBots
    Configurar Browser
    Acessar Página Home FutBots

E clico no menu Inicio
    [Documentation]    Step: Clica no menu Início
    Clicar Menu Inicio

E clico no menu Funcionalidades
    [Documentation]    Step: Clica no menu Funcionalidades
    Clicar Menu Funcionalidades

E clico no menu Casos de uso
    [Documentation]    Step: Clica no menu Casos de uso
    Clicar Menu Casos De Uso

E clico no menu Planos
    [Documentation]    Step: Clica no menu Planos
    Clicar Menu Planos

E clico no menu Blog
    [Documentation]    Step: Clica no menu Blog
    Clicar Menu Blog

E clico no menu FAQ
    [Documentation]    Step: Clica no menu FAQ
    Clicar Menu FAQ

E clico no menu Sobre nos
    [Documentation]    Step: Clica no menu Sobre nós
    Clicar Menu Sobre Nos

Entao valido a página Inicio carregada
    [Documentation]    Step: Valida carregamento da página inicial
    Validar Página Inicio Carregada

Entao valido a página Funcionalidades carregada
    [Documentation]    Step: Valida carregamento da página de funcionalidades
    Validar Página Funcionalidades Carregada

Entao valido a página Casos de uso carregada
    [Documentation]    Step: Valida carregamento da página de casos de uso
    Validar Página Casos De Uso Carregada

Entao valido a página Planos carregada
    [Documentation]    Step: Valida carregamento da página de planos
    Validar Página Planos Carregada

Entao valido a página Blog carregada
    [Documentation]    Step: Valida carregamento da página de blog
    Validar Página Blog Carregada

Entao valido a página FAQ carregada
    [Documentation]    Step: Valida carregamento da página de FAQ
    Validar Página FAQ Carregada

Entao valido a página Sobre nos carregada
    [Documentation]    Step: Valida carregamento da página sobre nós
    Validar Página Sobre Nos Carregada

# Keywords de Teardown
Finalizar Teste Home
    [Documentation]    Finaliza o teste fechando o browser
    Tirar Screenshot Com Nome    final
    Fechar Browser
