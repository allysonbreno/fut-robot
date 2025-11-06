*** Settings ***
Documentation     Locators da página Home da FutBots
...               Centraliza todos os seletores dos elementos da página inicial

*** Variables ***
# Menu de navegação
${HOME_MENU_INICIO}             //a[contains(@class, 'text-sm')][@href='/'][.='Início']
${HOME_MENU_FUNCIONALIDADES}    //a[contains(@class, 'text-sm')][@href='/funcionalidades'][.='Funcionalidades']
${HOME_MENU_CASOS_DE_USO}       //a[contains(@class, 'text-sm')][@href='/casos-de-uso'][.='Casos de uso']
${HOME_MENU_PLANOS}             //a[contains(@class, 'text-sm')][@href='/planos'][.='Planos']
${HOME_MENU_BLOG}               //a[contains(@class, 'text-sm')][@href='/blog'][.='Blog']
${HOME_MENU_FAQ}                //a[contains(@class, 'text-sm')][@href='/faq'][.='FAQ']
${HOME_MENU_SOBRE_NOS}          //a[contains(@class, 'text-sm')][@href='/sobre'][.='Sobre nós']

# Validações de carregamento de páginas
${HOME_PAGE_TITLE}              //h1[contains(text(), 'Automatize seus alertas esportivos com a')]
${HOME_PAGE_TITLE_SPAN}         //span[contains(text(), 'Futbots')]
${FUNCIONALIDADES_PAGE_TITLE}   //h2[contains(text(), 'Tudo o que você precisa em uma única plataforma')]
${CASOS_USO_PAGE_TITLE}         //h2[contains(text(), 'Perfeito para todos os perfis de apostadores')]
${PLANOS_PAGE_TITLE}            //h1[contains(text(), 'Qual é o seu perfil?')]
${BLOG_PAGE_TITLE}              //h1[contains(text(), 'Blog e Recursos')]
${FAQ_PAGE_TITLE}               //h1[contains(text(), 'Perguntas Frequentes')]
${SOBRE_NOS_PAGE_TITLE}         //h2[contains(text(), 'Sobre a Futbots')]
