
*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot
Resource    ../../FluxosAlternativos/Pessoa/CadastroPessoa.robot

*** Variables ***
${campoDescricaoGrade}                cphContent_txtDescricao
${campoPeriodoGrade}                  cphContent_ddlPeriodo  
${campoHorarioInicialGrade}            cphContent_txtHoraInicial
${campoHorarioFinalGrade}                cphContent_txtHoraFinal
${campoFormatoGrade}                cphContent_ddlGradeHoraria
${campoTipoGrade}                   cphContent_ddlTipoGrade 
${campoHoraGrade}                   cphContent_txtHora 
${campoDuracaoGrade}                cphContent_txtDuracao


*** Keywords ***
Em Grade de Aula, Em Descrição, inserir "${descricaoGrade}"
    Input Text    ${campoDescricaoGrade}     ${descricaoGrade}
    Aguardar tela de carregamento

Em Grade de Aula , Em Período, selecionar "${periodoGrade}"
    Selecionar a option "${periodoGrade}" no select/dropdown "${campoPeriodoGrade}"
    Aguardar tela de carregamento
    Sleep    1


Em Grade de Aula, Em Horário Inicial, inserir "${horaInicial}"
    Input Text    ${campoHorarioInicialGrade}     ${horaInicial}
    Sleep    1

Em Grade de Aula, Em Horário Final, inserir "${horaFinal}"
    Input Text    ${campoHorarioFinalGrade}      ${horaFinal}
    Aguardar tela de carregamento
    Clicar no campo com id "${campoHorarioInicialGrade}"
    Aguardar tela de carregamento
    Input Text    ${campoHorarioFinalGrade}     ${horaFinal}
    Sleep    1
    Sleep    1


Em Grade de Aula, Em Formato, selecionar "${formatoGrade}"
    Selecionar a option "${formatoGrade}" no select/dropdown "${campoFormatoGrade}"
    Aguardar tela de carregamento
    Sleep    1

Em Grade de Aula, Em Tipo, selecionar "${tipoAulaGrade}"
    Selecionar a option "${tipoAulaGrade}" no select/dropdown "${campoTipoGrade}"
    Aguardar tela de carregamento

Em Grade de Aula, Em Hora, inserir "${hora}"
    Input Text   ${campoHoraGrade}      ${hora}
    Sleep    2

Em Grade de Aula, Em Duração em Minutos, inserir "${minutos}"
    Input Text    ${campoDuracaoGrade}     ${minutos}
    Aguardar tela de carregamento
    Clicar no campo com id "${campoHoraGrade}"
    Aguardar tela de carregamento
    Input Text    ${campoDuracaoGrade}     ${minutos}
    Sleep    1

Em Grade de Aula, em consulta da Grade, clicar na ação Editar 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  INFANTIL AUTOMAÇÃO - 07:00
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Grade de Aula, em consulta da Grade, clicar na ação Excluir 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  INFANTIL AUTOMAÇÃO - 07:00
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

    
Em Grade de Aula, em consulta da Grade, clicar na ação Visualizar 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoLi_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  INFANTIL AUTOMAÇÃO - 07:00
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

    

