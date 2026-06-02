*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***
${campoSelecaoMatriz}              (//a[contains(@id,'0')])[72]
${campoValidaDe}                   cphContent_txtValidaDe
${campoValidaAte}                  cphContent_txtValidaAte


*** Keywords ***
 Na Matriz Curricular, em valida de, inserir uma data do ano letivo seguinte ao corrente 
    ${anoAtual}     Get Current Date    result_format=%Y
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoValidaDe}    02/02${anoSeguinte}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em valida ate, inserir uma data do ano letivo seguinte corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoValidaAte}    22/12${anoSeguinte}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EF CICLO I - 1º ANO AUTOMACAO"
    Sleep    3
    Clicar no campo com id "cphContent_dtlMatrizCurricular_lbtSelecionar_0"
    Aguardar tela de carregamento
    Sleep    3


Em Vincular a Matriz, em Ano Letivo, selecionar o ano seguinte ao corrente    
    ${anoAtual}     Get Current Date    result_format=%Y
    ${anoSeguinte}    Evaluate     ${anoAtual}+1
    Selecionar a option "${anoSeguinte}" no select/dropdown "cphContent_ddlAno"
    Aguardar tela de carregamento    