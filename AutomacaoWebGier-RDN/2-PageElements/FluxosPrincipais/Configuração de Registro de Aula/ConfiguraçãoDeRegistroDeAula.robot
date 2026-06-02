*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoEtapaModalidadeConfRegAula}        cphContent_ddlTipo
${campoLayouConfRegAula}                  cphContent_ddlLayout  


*** Keywords ***
Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidadeConfRegAula}"
    Aguardar tela de carregamento


Em Configuração de Registro de Aula, no Grid de consulta da Educação Infantil, clicar em ações e excluir 
    FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblTiposEnsino_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     EDUCAÇÃO INFANTIL    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e excluir
    FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblTiposEnsino_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     ENSINO FUNDAMENTAL  
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "${layout}"
    Selecionar a option "${layout}" no select/dropdown "${campoLayouConfRegAula}"
    Aguardar tela de carregamento

Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e editar
    FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblTiposEnsino_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     ENSINO FUNDAMENTAL  
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Configuração de Registro de Aula, em Campos Configuráveis, selecionar o chek box visualizar 
    Clicar no campo com id "cphContent_dtlResultado_chkVisualizar_0"
    Aguardar tela de carregamento

Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e visualizar modelo
    FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblTiposEnsino_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     ENSINO FUNDAMENTAL   
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizarModelo_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

