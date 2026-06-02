*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords ***
... 
Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "${EtapaModalidade}"
    Selecionar a option "${EtapaModalidade}" no select/dropdown "cphContent_ddlModalidadeEnsino"     
    Aguardar tela de carregamento

Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "${TipoEstabelecimento}"    
    Selecionar a option "${TipoEstabelecimento}" no select/dropdown "cphContent_ddlTipoEstabelecimento"
    Aguardar tela de carregamento
Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "${situação}" 
    Selecionar a option "${situação}" no select/dropdown "cphContent_ddlSituacao"     
    Aguardar tela de carregamento

Em Gestão de Calendário Escolar Validação, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    50
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCalendarioTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Calendário Escolar, em Educação Infantil, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    50
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCalendarioTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   CALENDÁRIO OFICIAL INFANTIL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Gestão de Calendário Escolar Validação, em Educação de Jovens e Adultos, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    50
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCalendarioTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Gestão de Calendário Escolar Validação, em Atendimento Educacional Especializado, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    50
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCalendarioTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   CALENDÁRIO ESCOLAR ATENDIMENTO EDUCACIONAL ESPECIALIZADO #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Calendário Escolar, clicar em Validar
    Clicar no campo com id "cphContent_btnAprovado"
    Aguardar tela de carregamento

Em Gestão de Calendário Escolar Validação, clicar em Ações e Histórico de Devoluções
    FOR  ${index}    IN RANGE    0    50
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCalendarioTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkHistorico_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END
Em Histórico de Devoluções, clicar em ok no modal
    Clicar no campo com id "cphContent_MensagemGrande_btnOk"
    Aguardar tela de carregamento