*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords/LoginSteps.robot

Documentation    
...    Feature: Login no Serverest


*** test cases ***
Scenario: Login válido
    Given que o usuário esteja na página de login
    When preencher o login com email "testadorqa@teste.com" e senha "Test@ndo123"
    And clicar no botão entrar
    Then o login deve ser realizado com sucesso