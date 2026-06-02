
*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoExigeRenovacao}            cphContent_ddlExigeRenovacao
${campoOrigem}                    cphContent_ddlTipoEstabelecimentoOri
${campoEsferaOrigem}              cphContent_ddlEsferaAdministrativaOri 
${campoNivelOrigem}               cphContent_ddlNivelEnsinoOri 
${campoCursoOrigem}               cphContent_ddlCicloEnsinoOrigem 
${campoDestino}                   cphContent_ddlTipoEstabelecimentoDest
${campoEsferaDestino}             cphContent_ddlEsferaAdministrativaDest
${campoNivelDestino}              cphContent_ddlNivelEnsinoDest
${campoCursoDestino}              cphContent_ddlCicloEnsinoDestino  
${campoTipoDeTransferencia}       cphContent_ddlTipoTransferencia     
${campoTransferenciaExcedencia}   cphContent_ddlExcedencia     



*** Keywords ***
Em Processo de Transferência, em Descrição, preencher com "${descricao}"
    Input Text    cphContent_txtDescricao    ${descricao}
    Sleep    2

Em Processo de Transferência, Em Exige Renovação, selecionar "${renovacao}"
    Selecionar a option "${renovacao}" no select/dropdown "${campoExigeRenovacao}"
    Aguardar tela de carregamento
    
Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "${origem}"
    Selecionar a option "${origem}" no select/dropdown "${campoOrigem}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "${esfera}"
    Selecionar a option "${esfera}" no select/dropdown "${campoEsferaOrigem}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "${nivel}"
    Selecionar a option "${nivel}" no select/dropdown "${campoNivelOrigem}"
    Aguardar tela de carregamento
    
Em Processo de Transferência, Em Curso Origem, selecionar "${curso}"
    Selecionar a option "${curso}" no select/dropdown "${campoCursoOrigem}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "${destino}"
    Selecionar a option "${destino}" no select/dropdown "${campoDestino}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "${esfera}"
    Selecionar a option "${esfera}" no select/dropdown "${campoEsferaDestino}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "${nivel}"
    Selecionar a option "${nivel}" no select/dropdown "${campoNivelDestino}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Curso Destino, selecionar "${curso}"
    Selecionar a option "${curso}" no select/dropdown "${campoCursoDestino}"
    Aguardar tela de carregamento

Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "${dias}"
    Input Text    cphContent_txtQuantidadeDiasEfetivarTransferencia    ${dias}
    Aguardar tela de carregamento

Em Processo de Transferência, Em Tipo de Transferência, selecionar "${tipoTransferencia}"
    Selecionar a option "${tipoTransferencia}" no select/dropdown "${campoTipoDeTransferencia}"
    Aguardar tela de carregamento    

Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "${excedencia}"
    Selecionar a option "${excedencia}" no select/dropdown "${campoTransferenciaExcedencia}"
    Aguardar tela de carregamento
    
Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar no campo com id "cphContent_chkAprovacaoSecretaria"
    Sleep    2

Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação Editar
    FOR     ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação Visualizar
    FOR     ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação excluir
    FOR     ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Processo de Transferência, Em Curso Origem Educação Especial Exclusiva, selecionar "${curso}"  
    Execute JavaScript   $('#cphContent_ddlCicloEnsinoOrigem [value="15"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCicloEnsinoOrigem").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1

Em Processo de Transferência, Em Curso Destino, para Educação Especial Exclusiva selecionar "${curso}"
    Execute JavaScript   $('#cphContent_ddlCicloEnsinoDestino [value="15"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCicloEnsinoDestino").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1


Em Processo de Transferência, Em Curso Origem Atendimento Educacional Especializado, selecionar "${curso}"  
    Execute JavaScript   $('#cphContent_ddlCicloEnsinoOrigem [value="16"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCicloEnsinoOrigem").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1

Em Processo de Transferência, Em Curso Destino Atendimento Educacional Especializado, selecionar "${curso}"
    Execute JavaScript   $('#cphContent_ddlCicloEnsinoDestino [value="16"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCicloEnsinoDestino").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1    