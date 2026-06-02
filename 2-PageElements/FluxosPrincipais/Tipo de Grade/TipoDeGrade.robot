*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***

*** Keywords ***
Em Tipo de Grade, em Sigla, digitar "${tipoDeGrade}"
    Input Text    cphContent_txtSigla    ${tipoDeGrade}
    Sleep    2

Em Tipo de Grade, em Descrição, digitar "${descricao}"
    Input Text    cphContent_txtDescricao    ${descricao}
    Sleep    2

Em Tipo de Grade, em Tipo de Horário, selecionar "${tipoDeGrade}"
    Selecionar a option "${tipoDeGrade}" no select/dropdown "cphContent_ddlTipoHorario"
    Aguardar tela de carregamento


Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Editar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   AULA REGULAR AUTOMAÇÃO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   

Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Visualizar
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   AULA REGULAR AUTOMAÇÃO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   


Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Excluir
    FOR  ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   AULA REGULAR AUTOMAÇÃO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   
