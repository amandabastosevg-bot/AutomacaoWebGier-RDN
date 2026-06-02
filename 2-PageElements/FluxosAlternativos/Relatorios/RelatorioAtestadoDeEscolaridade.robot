*** Settings ***
Library    SeleniumLibrary

Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords ***
Em Atestado de Escolaridade, em Turma, selecionar EF 1C-M
    Clicar no campo com id "cphContent_rptFiltros_rptDinamico_1_lnkDinamico_4"
    Aguardar tela de carregamento

Em Atestado de Escolaridade, em Aluno, selecionar TESTE ALUNO AUTOMAÇÃO
    Clicar no campo com id "cphContent_rptFiltros_rptDinamico_2_lnkDinamico_0"
    Aguardar tela de carregamento

Em Atestado de Escolaridade, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros  
    Sleep    3
    ${windowHandles}    Get Window Handles
    Switch Window   ${windowHandles}[1]
    Select Frame   ifrmRelatorio
    Wait Until Element Is Not Visible    lblErroInesperado
    Unselect Frame
    Sleep    2
    Close window
    Switch Window   ${windowHandles}[0]     