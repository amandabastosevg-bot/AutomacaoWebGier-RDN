*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***


*** Keywords ***
Em Professor, em Pesquisa, em Nome iserir "${nome}"  
    Input Text    cphContent_PesquisaPessoa_txtNome    ${nome}
    Sleep    2

Em Professor, em Pesquisar, selecionar o Professor Automação    
    Clicar no campo com id "cphContent_PesquisaPessoa_dtlConsultaPessoa_lbtSelecionar_0"
    Aguardar tela de carregamento

Em Professor, em Componente Curricular, selecionar "${componente}"
    Selecionar a option "${componente}" no select/dropdown "cphContent_lbDisciplina"    