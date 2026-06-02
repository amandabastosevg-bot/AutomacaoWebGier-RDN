*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${etapaModalidade}      cphContent_ddlTipoEnsino_chosen
${campoIniUniLetiva}    cphContent_txtIniUniLetiva
${campoFimUniLetiva}    cphContent_txtFimUniLetiva
${campoPeriodoAvaDe}    cphContent_txtDeNf
${campoPeriodoAvaAte}    cphContent_txtAteNf
${campoNotasConceitosFinaisDe}    cphContent_txtDeNotasConceitosFinais
${campoNotasConceitosFinaisAte}    cphContent_txtAteNotasConceitosFinais
${campoDataBaseMatricula}     cphContent_txtDataBaseIdadeMatricula

*** Keywords ***
Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "cphContent_ddlTipoEnsino"

Em Gerir Lançamentos, em Unidade Letiva, selecionar "${unidadadeLetiva}"
    IF    '${unidadadeLetiva}' == '1º Semestre'
        Execute JavaScript   $("#cphContent_ddlUnidadeLetiva").val('8').trigger('chosen:updated');
        Execute JavaScript   $('#cphContent_ddlUnidadeLetiva').trigger('change');
        Aguardar tela de carregamento
    ELSE IF  '${unidadadeLetiva}' == '2º Semestre'
        Execute JavaScript   $("#cphContent_ddlUnidadeLetiva").val('9').trigger('chosen:updated');
        Execute JavaScript   $('#cphContent_ddlUnidadeLetiva').trigger('change');
        Aguardar tela de carregamento
    ELSE
        Selecionar a option "${unidadadeLetiva}" no select/dropdown "cphContent_ddlUnidadeLetiva"
    END
    
Em Gerir Lançamentos, em 1 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    02/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    28/04${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    02/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    28/04${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    02/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    28/04${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    02/05${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    05/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    02/05${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    05/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    02/05${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    05/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    21/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    29/09${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    21/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    29/09${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    21/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    29/09${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 3 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    02/10${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    02/10${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    22/12${anoAtual}    
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    02/10${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 4 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente   
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    06/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    30/06${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    06/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    30/06${anoAtual}    
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    02/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    30/06${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 1 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente   
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    31/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    18/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    31/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}    18/12${anoAtual}    
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    31/07${anoAtual}
    Aguardar tela de carregamento
    Sleep    3
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    18/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, em 2 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoDataBaseMatricula}    30/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2
    Fechar o modal de calendário

Em Gerir Lançamentos, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO INFANTIL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END
Em Gerir Lançamentos, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO INFANTIL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoIniUniLetiva}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaDe}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário
    
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisDe}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoFimUniLetiva}    23/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoPeriodoAvaAte}   23/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário

    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${campoNotasConceitosFinaisAte}    23/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    1
    Fechar o modal de calendário


Em Gerir Lançamentos, em Ensino Fundamental, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   ENSINO FUNDAMENTAL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END
Em Gerir Lançamentos, Ensino Fundamental, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   ENSINO FUNDAMENTAL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA 1º Semestre, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - 1º SEMESTRE
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA 1º Semestre, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - 1º SEMESTRE
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA 2º Semestre, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - 2º SEMESTRE
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA 2º Semestre, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - 2º SEMESTRE
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA - Anual, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - ANUAL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em EJA - Anual, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA - 2º ANUAL
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em Atendimento Educacional Especializado, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   ATENDIMENTO EDUCACIONAL ESPECIALIZADO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em Atendimento Educacional Especializado, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   ATENDIMENTO EDUCACIONAL ESPECIALIZADO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Gerir Lançamentos, em Educação Especial Exclusiva, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO ESPECIAL EXCLUSIVA
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gerir Lançamentos, em Educação Especial Exclusiva, clicar em Ações e Excluir 
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlListaPilotoNotasFaltas_lblTEnsinoTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO ESPECIAL EXCLUSIVA
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlListaPilotoNotasFaltas_lnkDelete_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   
