*** Settings ***
Library    SeleniumLibrary

Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords ***

Em Beneficiários de Programas, em Escola, selecionar "${escola}"
    Selecionar a option "${escola}" no select/dropdown "cphContent_ddlInstituicao"
    Aguardar tela de carregamento

Em Beneficiários de Programa, clicar em "Relatório de Beneficiários de Programas Educacionais e Socio Educacionais"
    Selecionar a option "Relatório de Beneficiários de Programas Ed. e Sócio Ed." no select/dropdown "cphContent_ddlImprimir"
    Aguardar tela de carregamento

Em Beneficiários de Programa. em Imprimir, verificar se o relatório foi aberto sem erros   
    Sleep    3
    ${windowHandles}    Get Window Handles
    Switch Window   ${windowHandles}[1]
    Select Frame   ifrmRelatorio
    Wait Until Element Is Not Visible    lblErroInesperado
    Unselect Frame
    Sleep    2
    Close window
    Switch Window   ${windowHandles}[0]      