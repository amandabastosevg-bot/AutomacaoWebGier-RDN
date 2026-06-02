*** Settings ***
Library    SeleniumLibrary

*** Variables ***
*** Keywords ***

Verificar se o sistema exibe a mensagem: Login e/ou senha inválido(s)
    Element Should Be Visible    locator=lblerroLogin
    Sleep    time_=2