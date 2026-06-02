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