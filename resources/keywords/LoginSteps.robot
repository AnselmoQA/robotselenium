*** Settings ***
Library    SeleniumLibrary
Resource   ../pages/LoginPage.robot

*** Variables ***
${email}              teste@testandoqa.com
${senha}              A@123456

*** Keywords ***
Given que o usuário esteja na página de login
    Abrir página de login

When preencher o login com email "${email}" e senha "${senha}"
    Preencher email    ${email}
    Preencher senha    ${senha}

And clicar no botão entrar
    Clicar no botão entrar

Then o login deve ser realizado com sucesso
    Validar login com sucesso
