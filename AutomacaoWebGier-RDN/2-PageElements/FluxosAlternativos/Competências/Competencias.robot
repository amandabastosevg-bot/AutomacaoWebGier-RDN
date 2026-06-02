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
    Input Text    ${campoInicioCompetencia}    01/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Competências, em Fim da Competência de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimCompetencia}      02/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Início do Período de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoInicioPeriodo}      02/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Competências, em Fim do Período de Janeiro, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoFimPeriodo}         03/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1