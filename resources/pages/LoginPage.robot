*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL_LOGIN}          https://front.serverest.dev/login
${INPUT_EMAIL}        css:input[data-testid="email"]
${INPUT_PASSWORD}     css:input[data-testid="senha"]
${BTN_LOGIN}          css:button[data-testid="entrar"]
${TITLE_SUCCESS}      Serverest Store



*** Keywords ***
Abrir página de login
    Open Browser    ${URL_LOGIN}    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    ${INPUT_EMAIL}

Preencher email
    [Arguments]    ${email}
    Input Text    ${INPUT_EMAIL}    ${email}

Preencher senha
    [Arguments]    ${senha}
    Input Text    ${INPUT_PASSWORD}    ${senha}

Clicar no botão entrar
    Click Button    ${BTN_LOGIN}

Validar login com sucesso
    
    Title Should Be    Front - ServeRest
