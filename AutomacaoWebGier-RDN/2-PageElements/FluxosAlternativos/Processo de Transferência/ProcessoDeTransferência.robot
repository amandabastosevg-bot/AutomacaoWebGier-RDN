*** Settings ***
Library    SeleniumLibrary
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***
${campoExigeRenovacao}               cphContent_ddlExigeRenovacao
${campoOrigem}                       cphContent_ddlTipoEstabelecimentoOri
${campoEsferaOrigem}                 cphContent_ddlEsferaAdministrativaOri 
${campoEtapaModalidadeOrigem}        cphContent_ddlNivelEnsinoOri
${campoCursoOrigem}                  cphContent_ddlCicloEnsinoOrigem 
${campoDestino}                      cphContent_ddlTipoEstabelecimentoDest
${campoEsferaDestino}                cphContent_ddlEsferaAdministrativaDest
${campoEtapaModalidadeDestino}       cphContent_ddlNivelEnsinoDest
${campoCursoDestino}                 cphContent_ddlCicloEnsinoDestino  
${campoTipoDeTransferencia}          cphContent_ddlTipoTransferencia     
${campoTransferenciaExcedencia}      cphContent_ddlExcedencia     
${descricaoProcessoTransferencia}    cphContent_txtDescricao

*** Keywords ***
Em Processo de Transferência, em Descrição, inserir "${descricaoProcessoTransferencia}" 
    Input Text    cphContent_txtDescricao    ${descricaoProcessoTransferencia}
    Sleep    2
    
Em Processo de Transferência, em Ano Letivo, selecionar "${anoLetivoProcessoTransferencia}"
    Selecionar a option "${anoLetivoProcessoTransferencia}" no select/dropdown "cphContent_ddlAnoLetivo"

Em Processo de Transferência, em Exige Renovação, selecionar "${exigeRenovacaoProcessoTransferencia}"
    Selecionar a option "${exigeRenovacaoProcessoTransferencia}" no select/dropdown "cphContent_ddlExigeRenovacao"

Em Processo de Transferência, em Tipo de Estabelecimento de Origem, selecionar "${estabelecimentoOrigemProcessoTransferencia}"
    Selecionar a option "${estabelecimentoOrigemProcessoTransferencia}" no select/dropdown "cphContent_ddlTipoEstabelecimentoOri"

Em Processo de Transferência, em Esfera Administrativa de Origem, selecionar "${esferaAdmOrigemProcessoTransferencia}"
    Selecionar a option "${esferaAdmOrigemProcessoTransferencia}" no select/dropdown "cphContent_ddlEsferaAdministrativaOri"

Em Processo de Transferência, em Etapa/Modalidade de Origem, selecionar "${nivelEnsinoOrigemProcessoTransferencia}"
    Selecionar a option "${nivelEnsinoOrigemProcessoTransferencia}" no select/dropdown "cphContent_ddlNivelEnsinoOri"

Em Processo de Transferência, Curso de Origem, selecionar "${campoCursoOrigem}"
    Selecionar a option "${campoCursoOrigem}" no select/dropdown "cphContent_ddlCicloEnsinoOrigem"

Em Processo de Transferência, em Tipo de Estabelecimento de Destino, selecionar "${estabelecimentoDestinoProcessoTransferencia}"
    Selecionar a option "${estabelecimentoDestinoProcessoTransferencia}" no select/dropdown "cphContent_ddlTipoEstabelecimentoDest"

Em Processo de Transferência, em Esfera Administrativa de Destino, selecionar "${esferaAdmDestinoProcessoTransferencia}"
    Selecionar a option "${esferaAdmDestinoProcessoTransferencia}" no select/dropdown "cphContent_ddlEsferaAdministrativaDest"

Em Processo de Transferência, em Etapa/Modalidade de Destino, selecionar "${nivelEnsinoDestinoProcessoTransferencia}"
    Selecionar a option "${nivelEnsinoDestinoProcessoTransferencia}" no select/dropdown "cphContent_ddlNivelEnsinoDest"

Em Processo de Transferência, Curso de Destino, selecionar "${campoCursoDestino}"
    Selecionar a option "${campoCursoDestino}" no select/dropdown "cphContent_ddlCicloEnsinoDestino"

Em Processo de Transferência, em Tipo de Transferência, selecionar "${tipoTransferenciaProcessoTransferencia}"
    Selecionar a option "${tipoTransferenciaProcessoTransferencia}" no select/dropdown "cphContent_ddlTipoTransferencia"

Em Processo de Transferência, em Permite Transferência por Excedência, selecionar "${permiteTransferenciaExcedenciaProcessoTransferencia}"
    Selecionar a option "${permiteTransferenciaExcedenciaProcessoTransferencia}" no select/dropdown "cphContent_ddlExcedencia"

Clicar em Atualizar    
    Clicar no campo com Xpath "//input[contains(@value,'Atualizar')]"
    Dormir


Em Processo de Tranferência Clicar em Ações e Editar
    FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     TESTE TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

           
Em Processo de Tranferência Clicar em Ações e Excluir 
     FOR     ${index}    IN RANGE    0    10
    ${busca}    Set Variable    cphContent_dtlConsulta_lblDescricaoTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2