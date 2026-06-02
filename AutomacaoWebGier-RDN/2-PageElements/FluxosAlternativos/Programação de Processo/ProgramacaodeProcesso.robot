*** Settings ***
Library     SeleniumLibrary
Library     String
Library     FakerLibrary    locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${dataInicio}   cphContent_txtDataInicio
${dataFim}   cphContent_txtDataFim

*** Keywords ***
Em Programação de Processo, em Tipo de Processo selecionar "${tipoProcesso}" 
    Selecionar a option "${tipoProcesso}" no select/dropdown "cphContent_ddlTipoProcesso"
    Aguardar tela de carregamento
    Sleep    2

Em Programação de Processo, em Processo selecionar "${processo}" 
    Set Suite Variable    ${processo}
    Selecionar a option "${processo}" no select/dropdown "cphContent_ddlProcesso"
    Aguardar tela de carregamento   

Em Programação de Processo, em Ambiente Utilizado selecionar "${ambienteUtilizado}"
    Run Keyword If  '${ambienteUtilizado}' == 'Gier'    Execute JavaScript   document.getElementById("cphContent_rblAmbiente_0").click();
    Aguardar tela de carregamento

Em Programação de Processo, em Data Inicio informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable  ${anoAtual}
    Input Text     ${dataInicio}     02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Programação de Processo, em Data Inicio, inserir uma data inválida
    Set Suite Variable    ${dataInicio}
    Input Text    cphContent_txtDataInicio   "00/00/0000"
    Aguardar carregamento Portal
    Fechar o modal de calendário
Em Programação de Processo, em Data Fim informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text     ${dataFim}     02/06${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Programação de Processo, em Data Fim, inserir uma data inválida
    Set Suite Variable    ${dataFim}
    Input Text  cphContent_txtDataFim   "00/00/0000"
    Aguardar carregamento Portal
    Fechar o modal de calendário

Em Programação de Processo, em Data Fim, inserir ano anterior ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoAnterior}    Evaluate    ${anoAtual}-1
    Input Text    ${dataFim}     23/12${anoAnterior}
    Aguardar tela de carregamento
    Fechar o modal de calendário
Em Programação de Processo, em Hora Inicio inserir "${hora}"
    Input Text  cphContent_txtHoraInicio  ${hora}

Em Programação de Processo, em Hora Fim inserir "${hora}"
    Input Text  cphContent_txtHoraFim     ${hora}

Em Programação de Processo, em Dias da Semana Inserir "${diaSemana}"
     Run Keyword If     '${diaSemana}' == 'Todos'  Execute JavaScript   document.getElementById("cblDiaSemana_7").click();
    Run Keyword If  '${diaSemana}' == 'Segunda-Feira'   Execute JavaScript  document.getElementById("cblDiaSemana_1").click();
    Aguardar tela de carregamento

Em Ano Letivo, selecionar "${anoLetivo}"
    Selecionar a option "${anoLetivo}" no select/dropdown "cphContent_ddlAnoLetivo"
