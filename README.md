# Projeto Robot Framework - Page Object Pattern

Projeto base de automação web usando Robot Framework com Page Object Pattern e Browser Library.

## Estrutura do Projeto

```
fut-robot/
├── .vscode/                       # Configurações do VSCode
│   ├── settings.json             # Configurações do projeto
│   ├── launch.json               # Configurações de debug
│   └── extensions.json           # Extensões recomendadas
├── venv/                          # Ambiente virtual Python
├── tests/                         # Cenários de teste
│   └── login_test.robot          # Testes de login
├── resources/                     # Resources do Robot Framework
│   ├── keywords/                  # Keywords customizadas (steps)
│   │   └── login_keywords.robot  # Keywords de login
│   ├── pages/                     # Page Objects
│   │   └── login_page.robot      # Page Object de login
│   └── locators/                  # Elementos (seletores)
│       └── login_locators.robot  # Locators de login
├── config/                        # Configurações
│   └── settings.robot            # Settings globais
├── results/                       # Resultados dos testes
├── requirements.txt               # Dependências Python
├── .gitignore                     # Git ignore
└── README.md                      # Documentação
```

## Pré-requisitos

- Python 3.9 ou superior instalado no sistema
- Git Bash ou terminal similar (Windows)
- VSCode com extensão Robot Framework Language Server (recomendado)

## Instalação do Projeto (Primeira Vez)

### 1. Criar o Ambiente Virtual

```bash
# Navegue até a pasta do projeto
cd /c/Users/ALLYSON/OneDrive/Desktop/fut-robot

# Crie o ambiente virtual
python -m venv venv
```

### 2. Ativar o Ambiente Virtual

**Windows (Git Bash/MINGW):**
```bash
source venv/Scripts/activate
```

**Windows (CMD):**
```cmd
venv\Scripts\activate
```

**Linux/Mac:**
```bash
source venv/bin/activate
```

### 3. Instalar Dependências

```bash
# Instalar Robot Framework e Browser Library
pip install -r requirements.txt
```

### 4. Inicializar a Browser Library

```bash
# Instalar os navegadores (Chromium, Firefox, Webkit)
rfbrowser init
```

Este comando baixa e instala automaticamente os navegadores necessários (não precisa ter Chrome instalado!).

### 5. Verificar Instalação

```bash
robot --version
rfbrowser --version
```

**Pronto!** Agora você pode executar os testes.

---

## Uso Diário (Projeto Já Instalado)

Se o projeto já está instalado, basta:

```bash
# 1. Ativar ambiente virtual
source venv/Scripts/activate

# 2. Executar testes
robot -d results tests/

# 3. Ver relatório
# Abrir results/report.html no navegador
```

---

## Configuração do VSCode

O projeto já inclui configurações do VSCode na pasta `.vscode/` para melhor experiência de desenvolvimento.

### Passos para configurar:

1. **Instale a extensão recomendada:**
   - Abra o VSCode na pasta do projeto
   - Quando aparecer a notificação, clique em "Install" para instalar as extensões recomendadas
   - Ou instale manualmente: `Robot Framework Language Server` (Robocorp)

2. **Reinicie o Language Server:**
   - Pressione `Ctrl+Shift+P` (ou `Cmd+Shift+P` no Mac)
   - Digite: `Robot Framework: Clear caches and restart`
   - Pressione Enter

3. **Verifique o interpretador Python:**
   - Pressione `Ctrl+Shift+P`
   - Digite: `Python: Select Interpreter`
   - Selecione o interpretador do venv: `./venv/Scripts/python.exe`

Após esses passos, o VSCode reconhecerá as keywords da Browser Library e oferecerá autocompletar, navegação e validação de sintaxe.

## Executando os Testes

### 1. Ativar o Ambiente Virtual

**Sempre ative o ambiente virtual antes de executar os testes:**

```bash
# Windows (Git Bash/MINGW)
source venv/Scripts/activate

# Windows (CMD)
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

### 2. Comandos Básicos

```bash
# Executar todos os testes
robot -d results tests/

# Executar um teste específico
robot -d results tests/login_test.robot

# Executar testes em modo headless
robot -d results -v HEADLESS:True tests/
```

### 3. Executar por Tags

```bash
# Apenas testes smoke
robot -d results -i smoke tests/

# Apenas testes positivos
robot -d results -i positivo tests/

# Apenas testes negativos
robot -d results -i negativo tests/

# Apenas testes de login
robot -d results -i login tests/
```

### 4. Executar em Browsers Específicos

```bash
# Chrome (padrão)
robot -d results -v BROWSER:chromium tests/

# Firefox
robot -d results -v BROWSER:firefox tests/

# Webkit (Safari)
robot -d results -v BROWSER:webkit tests/
```

### 5. Opções Avançadas

```bash
# Log verbose (debug)
robot -d results -L DEBUG tests/

# Executar testes específicos por nome
robot -d results -t "CT001*" tests/

# Combinar múltiplas opções
robot -d results -v HEADLESS:True -i smoke -L DEBUG tests/
```

## Padrão Page Object

Este projeto segue o padrão Page Object Model (POM) com a seguinte organização:

### 1. Locators (resources/locators/)
Armazena todos os seletores dos elementos da página.

```robot
*** Variables ***
${LOGIN_INPUT_USERNAME}      id=username
${LOGIN_INPUT_PASSWORD}      id=password
```

### 2. Page Objects (resources/pages/)
Contém as ações específicas de cada página.

```robot
*** Keywords ***
Preencher Campo Username
    [Arguments]        ${username}
    Fill Text          ${LOGIN_INPUT_USERNAME}    ${username}
```

### 3. Keywords (resources/keywords/)
Steps de alto nível para os testes (camada BDD).

```robot
*** Keywords ***
Quando faço login com credenciais válidas
    Preencher Campo Username    ${VALID_USERNAME}
    Preencher Campo Password    ${VALID_PASSWORD}
    Clicar Em Botão Login
```

### 4. Tests (tests/)
Cenários de teste usando as keywords.

```robot
*** Test Cases ***
CT001 - Login com credenciais válidas
    Dado que acesso a página de login
    Quando faço login com credenciais válidas
    Então devo ser redirecionado para o dashboard
```

## Configurações

Edite `config/settings.robot` para ajustar:

- **Browser:** chromium, firefox, webkit
- **Headless:** True/False
- **Timeout:** Tempo de espera padrão
- **URLs:** URLs do ambiente
- **Credenciais:** Usuários e senhas para teste

## Visualizando Resultados

Após executar os testes, os seguintes arquivos são gerados na pasta `results/`:

- **log.html** - Log detalhado da execução
- **report.html** - Relatório resumido
- **output.xml** - Saída em XML
- **screenshots/** - Screenshots capturados

Abra o arquivo `report.html` no navegador para visualizar os resultados.

## Boas Práticas

1. **Sempre use o ambiente virtual** antes de executar os testes
2. **Mantenha os locators separados** das ações da página
3. **Use keywords descritivas** no estilo BDD (Dado/Quando/Então)
4. **Adicione tags** aos testes para facilitar a execução seletiva
5. **Documente** cada keyword com `[Documentation]`
6. **Capture screenshots** em pontos importantes do teste
7. **Use variáveis** para dados sensíveis e URLs

## Adicionando Novos Testes

### 1. Criar novos locators
Crie um arquivo em `resources/locators/nome_page_locators.robot`

### 2. Criar Page Object
Crie um arquivo em `resources/pages/nome_page.robot`

### 3. Criar Keywords
Crie um arquivo em `resources/keywords/nome_keywords.robot`

### 4. Criar Teste
Crie um arquivo em `tests/nome_test.robot`

## Troubleshooting

### Browser não inicializa
```bash
venv/Scripts/rfbrowser.exe init
```

### Erro de permissão
Execute o terminal como administrador

### Timeout nos testes
Aumente o valor de `${TIMEOUT}` em `config/settings.robot`

## Documentação Oficial

- [Robot Framework](https://robotframework.org/)
- [Browser Library](https://marketsquare.github.io/robotframework-browser/)
- [Playwright](https://playwright.dev/)

## Suporte

Para dúvidas ou problemas, consulte a documentação oficial ou abra uma issue no repositório.
