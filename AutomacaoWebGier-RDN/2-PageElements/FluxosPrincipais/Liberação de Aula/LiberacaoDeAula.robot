*** Settings ***
Library    SeleniumLibrary

Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords ***
Em Solicitação de Liberação de Aula, em Escola, selecionar "${escola}"
    Selecionar a option "${escola}" no select/dropdown "cphContent_ddlEscola"