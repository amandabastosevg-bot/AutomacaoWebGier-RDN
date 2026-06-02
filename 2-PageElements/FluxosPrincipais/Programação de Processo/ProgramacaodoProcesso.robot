*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${dataInicio}                    cphContent_txtDataInicio
${dataFim}                       cphContent_txtDataFim

*** Keywords *** 
Em Programação de Processo, em Tipo de Processo selecionar "${tipoProcesso}" 
    Selecionar a option "${tipoProcesso}" no select/dropdown "cphContent_ddlTipoProcesso"
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Processo selecionar "${processo}" 
    Set Suite Variable    ${processo}
    Selecionar a option "${processo}" no select/dropdown "cphContent_ddlProcesso"
    Aguardar tela de carregamento    
        
Em Programação de Processo, em Ambiente Utilizado selecionar Gier
    Clicar no campo com id "cphContent_rblAmbiente_0"
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Data Inicio informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataInicio}    02/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Data Fim informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataFim}    02/06${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Hora Inicio inserir "${hora}"
    Input Text    cphContent_txtHoraInicio    ${hora} 
    Sleep    2  

Em Programação de Processo, em Hora Fim inserir "${hora}"
    Input Text    cphContent_txtHoraFim    ${hora}   
    Sleep    2

Em Programação de Processo, em Dias da Semana Inserir "Dia da Semana"  
    Clicar no campo com id "cblDiaSemana_1"
    Clicar no campo com id "cblDiaSemana_2"
    Clicar no campo com id "cblDiaSemana_3"
    Clicar no campo com id "cblDiaSemana_4"
    Clicar no campo com id "cblDiaSemana_5"
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, clicar em Ações e Editar
    Clicar no campo com id "cphContent_dtlConsulta_A2_0"
    Clicar no campo com id "cphContent_dtlConsulta_lnkEditar_0"
    Aguardar tela de carregamento

Em Programação de Processo, Em Editar, em Data Inicio informar uma data do ano letivo corrente
     ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataInicio}    06/07${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, Em Editar, em Data Fim informar uma data do ano letivo corrente
     ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataFim}    23/12${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Dias da Semana Inserir "Todos" 
    Clicar no campo com id "cblDiaSemana_7"  
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, Em editar no Grid, clicar em Ações e Editar
    Clicar no campo com id "cphContent_dtlConsulta_A2_280"
    Clicar no campo com id "cphContent_dtlConsulta_lnkEditar_280"
    Aguardar tela de carregamento
    

Em Programação de Processo, Em editar no Grid, clicar em Ações e Excluir
    Clicar no campo com id "cphContent_dtlConsulta_A2_280"
    Clicar no campo com id "cphContent_dtlConsulta_lnkExcluir_280"
    Aguardar tela de carregamento
    

Em Programação de Processo, clicar em Ações e Excluir
    Clicar no campo com id "cphContent_dtlConsulta_A2_0"
    Clicar no campo com id "cphContent_dtlConsulta_lnkExcluir_0"






