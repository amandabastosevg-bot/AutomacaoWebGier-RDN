*** Settings ***
Library    SeleniumLibrary

Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoNomePeriodoLancamento}            cphContent_txtNomePeriodoLancamento
${campoInicioCompetencia}                cphContent_txtInicioCompetencia
${campoFimCompetencia}                   cphContent_txtFimCompetencia
${campoInicioPeriodo}                    cphContent_txtInicioPeriodo
${campoFimPeriodo}                       cphContent_txtFimPeriodo

*** Keywords ***
Em Nome do Período de Lançamento, digitar "${nome}"
    Input Text    ${campoNomePeriodoLancamento}    ${nome}
    Sleep    1    

Em Competências, em Início da Competência de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    01/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      15/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      01/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Fim do Período de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         17/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO, clicar nas ações Editar 
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlConsulta_lblNomePeriodoLancamentoLi_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    JANEIRO - 1ª QUINZENA AUTOMACAO 
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO, clicar nas ações Visualizar 
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlConsulta_lblNomePeriodoLancamentoLi_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO 
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO, clicar nas ações Excluir 
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlConsulta_lblNomePeriodoLancamentoLi_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO 
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Competências, em Início da Competência de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    16/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      31/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      16/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Fim do Período de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         03/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início da Competência de Fevereiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    01/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Fevereiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      15/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Fevereiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      01/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Fevereiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         10/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Início da Competência de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    16/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      28/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      16/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         31/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Início da Competência de Março, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    01/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Março, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      15/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Março, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      01/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Março, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         27/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Início da Competência de Março 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    16/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Março 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      31/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Março 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      16/03${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Março 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         05/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início da Competência de Abril, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    01/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Abril, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      15/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Abril, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      01/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Abril, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         17/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Início da Competência de Abril 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    16/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Abril 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      30/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Abril 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      16/04${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Abril 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         03/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


 Em Competências, em Início da Competência de Maio, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    01/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Maio, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      15/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Maio, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      01/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Maio, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         17/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Início da Competência de Maio 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioCompetencia}    16/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Maio 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      31/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Maio 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      16/05${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   

Em Competências, em Fim do Período de Maio 2 quinzena, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         05/06${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1   