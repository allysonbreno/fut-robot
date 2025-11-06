*** Settings ***
Documentation     Arquivo de configurações globais do projeto
Library           Browser    auto_closing_level=SUITE    enable_playwright_debug=${False}

*** Variables ***
# Configurações de Browser
${BROWSER}              chromium
${HEADLESS}             ${False}
${TIMEOUT}              30s

# URLs
${BASE_URL}             https://futbots.com.br/
${LOGIN_URL}            ${BASE_URL}app/login

# Credenciais (Em produção, use variáveis de ambiente ou arquivos externos)
${VALID_USERNAME}       user@example.com
${VALID_PASSWORD}       SecurePass123

# Diretórios
${RESULTS_DIR}          ${CURDIR}/../results
${SCREENSHOTS_DIR}      ${RESULTS_DIR}/screenshots

*** Keywords ***
Configurar Browser
    [Documentation]    Configura e abre o browser com as definições padrão
    New Browser        ${BROWSER}    headless=${HEADLESS}
    New Context        viewport=${{ {'width': 1920, 'height': 1080} }}
    New Page           ${BASE_URL}

Fechar Browser
    [Documentation]    Fecha o browser e limpa o contexto
    Close Browser

Tirar Screenshot Com Nome
    [Documentation]    Tira um screenshot com nome personalizado
    [Arguments]        ${nome}
    Take Screenshot
