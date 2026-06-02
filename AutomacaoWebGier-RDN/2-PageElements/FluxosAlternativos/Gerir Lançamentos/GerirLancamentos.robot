*** Settings ***
Library    SeleniumLibrary
Resource    ../../../1-Hooks/1-Principal.robot
Library    DateTime

*** Variables ***
${campoIniUniLetiva}   cphContent_txtIniUniLetiva 
${campoFimUniLetiva}    cphContent_txtFimUniLetiva
${campoPeriodoAvaDe}    cphContent_txtDeNf
${campoPeriodoAvaAte}    cphContent_txtAteNf
${campoNotasConceitosFinaisDe}    cphContent_txtDeNotasConceitosFinais
${campoNotasConceitosFinaisAte}    cphContent_txtAteNotasConceitosFinais
${campoDataBaseMatricula}     cphContent_txtDataBaseIdadeMatricula
${campoListaPilotoDe}     cphContent_txtDeLp
${campoListaPilotoAte}        cphContent_txtAteLp

*** Keywords ***

Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "cphContent_ddlTipoEnsino"

Em Gerir Lançamentos, em Unidade Letiva, selecionar "${unidadadeLetiva}"
    IF    '${unidadadeLetiva}' == '2º Semestre'
        Execute JavaScript   $("#cphContent_ddlUnidadeLetiva").val('9').trigger('chosen:updated');
        Execute JavaScript   $('#cphContent_ddlUnidadeLetiva').trigger('change');
        Aguardar tela de carregamento
    ELSE
        Selecionar a option "${unidadadeLetiva}" no select/dropdown "cphContent_ddlUnidadeLetiva"
    END

Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir "${dataInicial}"
    Clear Element Text    cphContent_txtIniUniLetiva
    Input Text    cphContent_txtIniUniLetiva    ${dataInicial}
    Fechar o modal de calendário
Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano anterior ao corrente
    ${anoAnterior}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAnterior} 
    ${anoAnterior}    Evaluate    ${anoAnterior}-1
    Input Text    ${campoIniUniLetiva}    02/01${anoAnterior}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano seguinte ao corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoIniUniLetiva}    02/01${anoSeguinte}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Fim Unidade Letiva, inserir "${dataFinal}"
    Clear Element Text    cphContent_txtFimUniLetiva
    Input Text    cphContent_txtFimUniLetiva    ${dataFinal}
    Fechar o modal de calendário

Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano anterior ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoAnterior}    Evaluate    ${anoAtual}-1
    Input Text    ${campoFimUniLetiva}    28/04${anoAnterior}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoFimUniLetiva}    02/02${anoSeguinte}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações De, inserir "${data}"
    Clear Element Text    cphContent_txtDeNf
    Input Text    cphContent_txtDeNf    ${data}
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações De, inserir ano anterior ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoAnterior}    Evaluate    ${anoAtual}-1
    Input Text    ${campoPeriodoAvaDe}    02/01${anoAnterior}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações De, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoPeriodoAvaDe}    02/04${anoSeguinte}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações Até, inserir "${data}"
    Clear Element Text  cphContent_txtAteNf  
    Input Text    cphContent_txtAteNf    ${data}
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano anterior ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoAnterior}    Evaluate    ${anoAtual}-1
    Input Text    ${campoPeriodoAvaAte}    02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoPeriodoAvaAte}    02/02${anoSeguinte}
    Aguardar tela de carregamento
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em Período das Notas/Conceitos Finais De, inserir "${data}"
    Clear Element Text    cphContent_txtDeNotasConceitosFinais
    Input Text    cphContent_txtDeNotasConceitosFinais    ${data}
    Fechar o modal de calendário
Em Gerir Lançamentos, em Período das Notas/Conceitos Finais De, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    ${anoSeguinte}    Evaluate    ${anoAtual}+1 
    Input Text    ${campoNotasConceitosFinaisDe}    02/02${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Notas/Conceitos Finais Até, inserir "${data}"
    Clear Element Text    cphContent_txtAteNotasConceitosFinais
    Input Text    cphContent_txtAteNotasConceitosFinais    ${data}
    Fechar o modal de calendário

Em Gerir Lançamentos, em Período das Notas/Conceitos Finais Até, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoNotasConceitosFinaisAte}    02/04${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário
Em Gerir Lançamentos, em Período da Lista Piloto De, inserir "${data}"
    Clear Element Text    cphContent_txtDeLp
    Input Text    cphContent_txtDeLp    ${data}
    Fechar o modal de calendário
Em Gerir Lançamentos, em Período da Lista Piloto De, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoListaPilotoDe}    02/02${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário
Em Gerir Lançamentos, Período da Lista Piloto Até, inserir "${data}"
    Clear Element Text    cphContent_txtAteLp
    Input Text    cphContent_txtAteLp    ${data}
    Fechar o modal de calendário
Em Gerir Lançamentos, em Período da Lista Piloto Até, inserir ano seguinte ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoSeguinte}    Evaluate    ${anoAtual}+1
    Input Text    ${campoListaPilotoAte}    02/04${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário
Em Gerir Lançamentos, em Data Base Idade Matrícula, inserir "${data}"        
    Clear Element Text    cphContent_txtDataBaseIdadeMatricula
    Input Text    cphContent_txtDataBaseIdadeMatricula    ${data}
    Fechar o modal de calendário
Em Gerir Lançamentos, clicar em Ações e Editar
    Execute JavaScript  xPathResult = document.evaluate("//input[@name='ctl00$cphContent$dtlListaPilotoNotasFaltas$ctl00$A2'][contains(@id,'0')]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
    Execute JavaScript  xPathResult.singleNodeValue.click()
    Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_0").click();
    Aguardar tela de carregamento