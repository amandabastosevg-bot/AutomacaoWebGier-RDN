
*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoTipoEstabelecimentoEscolaMatricula}    cphContent_ddlTipoEstabelecimento
${campoEtapaModalidadeEscolaMatricula}        cphContent_ddlModalidade
${campoEscolaEscolaMatricula}                 cphContent_ddlEscola


*** Keywords ***
Em Escola Autorizada A Receber Matrícula, em Tipo de Estabelecimento, selecionar "${tipoEstabelecimento}"
    Selecionar a option "${tipoEstabelecimento}" no select/dropdown "${campoTipoEstabelecimentoEscolaMatricula}"
    Aguardar tela de carregamento

Em Escola Autorizada A Receber Matrícula, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidadeEscolaMatricula}"
    Aguardar tela de carregamento
    
Em Escola Autorizada A Receber Matrícula, verificar se as opções estão selecionadas, e selecionar caso não estejam
    FOR     ${index}    IN RANGE    0    20
        ${campoCheckbox}    Set Variable    cphContent_dtlEscolas_chkTodosTd_${index}
        ${verificaCheckboxExiste}            Run Keyword And Return Status   Wait Until Element Is Visible    ${campoCheckbox}    0.2
        ${verificaCheckboxNaoExiste}            Run Keyword And Return Status   Wait Until Element Is Not Visible    ${campoCheckbox}    0.2
        ${verificaCheckboxEstaClicado}       Run Keyword And Return Status   Checkbox Should Be Selected    ${campoCheckbox}
        ${verificaCheckboxNaoEstaClicado}       Run Keyword And Return Status   Checkbox Should Not Be Selected    ${campoCheckbox}
        
        IF    ${verificaCheckboxExiste} and ${verificaCheckboxEstaClicado}
            Log    Checkbox existe e está selecionado
        END
        
        IF  ${verificaCheckboxExiste} and ${verificaCheckboxNaoEstaClicado}
            Execute JavaScript  document.getElementById("${campoCheckbox}").click();
            Aguardar tela de carregamento
        END
        
        IF  ${verificaCheckboxNaoExiste}
            Log    Checkbox Não Existe 
            Exit For Loop
        END
    END    

Em Escola Autorizada A Receber Matrícula, verificar se as opções foram salvas corretamente
    FOR     ${index}    IN RANGE    0    20
        ${campoCheckbox}    Set Variable    cphContent_dtlEscolas_chkTodosTd_${index}
        ${verificaCheckboxExiste}    Run Keyword And Return Status   Wait Until Element Is Visible    ${campoCheckbox}    0.2
        ${verificaCheckboxEstaClicado}    Run Keyword And Return Status   Element Attribute Value Should Be    ${campoCheckbox}    checked    true
        ${verificaCheckboxNaoExiste}            Run Keyword And Return Status   Wait Until Element Is Not Visible    ${campoCheckbox}    0.2

        IF  ${verificaCheckboxExiste} and ${verificaCheckboxEstaClicado} 
            Log    Checkbox foi salvo corretamente   
        ELSE IF    ${verificaCheckboxNaoExiste}
            Exit For Loop
        ELSE
            Fail    Checkbox selecionado não foi salvo corretamente
        END

    END
