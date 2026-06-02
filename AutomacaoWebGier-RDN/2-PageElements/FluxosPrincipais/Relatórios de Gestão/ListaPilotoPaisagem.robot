*** Settings ***
Library    SeleniumLibrary

Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords ***
Em Lista Piloto Paisagem, em Etapa/Modalidade, selecionar Ensino Fundamental 
    Clicar no campo com id "cphContent_rptFiltros_rptDinamico_1_chkitem_4"
    Aguardar tela de carregamento
    
Em Lista Piloto Paisagem, em Turma, selecionar EF 1C-M
    Clicar no campo com id "cphContent_rptFiltros_rptDinamico_2_chkitem_3"
    Aguardar tela de carregamento

Em Lista Piloto Paisagem, em Imprimir, verificar se o Relatório de Lista Piloto (Paisagem) foi aberto sem erros
    Sleep    3
    ${windowHandles}    Get Window Handles
    Switch Window   ${windowHandles}[1]
    Select Frame   ifrmRelatorio
    Wait Until Element Is Not Visible    lblErroInesperado
    Unselect Frame
    Sleep    2
    Close window
    Switch Window   ${windowHandles}[0]     