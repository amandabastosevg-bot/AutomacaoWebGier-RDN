*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***


*** Keywords ***
Em Relação de Alunos com Necessidades Especiais, em Escola, selecionar "CEUC (EE Diego Cristian Bazilio Camargo)"
    Clicar no campo com id "cphContent_rptFiltros_rptDinamico_1_chkitem_31"
    Aguardar tela de carregamento

Em Relação de Alunos com Necessidades Especiais, em Imprimir, verificar se o relatório foi aberto sem erros
    Sleep    3
    ${windowHandles}    Get Window Handles
    Switch Window   ${windowHandles}[1]
    Select Frame   ifrmRelatorio
    Wait Until Element Is Not Visible    lblErroInesperado
    Unselect Frame
    Sleep    2
    Close window
    Switch Window   ${windowHandles}[0] 
