*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***
${DataPortaria}                              cphContent_txtDataPortaria
${dataIníc.Lanç.Vagas}                       cphContent_txtIPrevVagas
${dataFim.Lanç.Vagas}                        cphContent_txtFPrevVagas
${dataIníc.Pré-Matrícula}                    cphContent_txtInicioPreMatricula
${dataFim.Pré-Matrícula}                     cphContent_txtFimPreMatricula
${dataBaseIdade}                             cphContent_txtDataBaseCalculoIdade
${botaoAcoesTipodeAtividade}                 cphContent_dtlConsulta_lbtSelecionar_0  
${campoAcoesEditarTipodeAtividade}           cphContent_dtlConsulta_lnkEditar_0 
${campoAcoesExluirTipodeAtividade}           cphContent_dtlConsulta_lnkExcluir_0 

*** Keywords *** 
Em Processo de Matrícula, em Data Portaria, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${DataPortaria}    02/01${anoAtual}
    Aguardar tela de carregamento
    Sleep    2


Em Processo de Matrícula, em Portaria, inserir "${Portaria}"
    Input Text    cphContent_txtPortaria    ${Portaria}  
    Sleep    2

Em Processo de Matrícula, em Descrição, digitar a descrição "${Descrição}"
    Set Suite Variable    ${Descrição}
    Input Text    cphContent_txtDescricao    ${Descrição}
    Sleep    2

Em Processo de Matrícula, em Origem das Vagas, selecionar "${vagasReais}"
   Selecionar a option "${vagasReais}" no select/dropdown "cphContent_lblOrigemVagas"
   Aguardar tela de carregamento
   Sleep    2

Em Processo de Matrícula, em Iníc. Lanç.Vagas, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataIníc.Lanç.Vagas}    01/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    2

Em Processo de Matrícula, em Fim. Lanç.Vagas, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataFim.Lanç.Vagas}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    2

Em Processo de Matrícula, em Iníc. Pré-Matrícula, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataIníc.Pré-Matrícula}    01/02${anoAtual}
    Aguardar tela de carregamento
    Sleep    2

Em Processo de Matrícula, em Fim Pré-Matrícula, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataFim.Pré-Matrícula}    22/12${anoAtual}
    Aguardar tela de carregamento
    Sleep    2

Em Processo de Matrícula, em Matrícula Excedente, selecionar "${Excedente}"
    Selecionar a option "${Excedente}" no select/dropdown "cphContent_ddlPermiteMatriculaExcedente"
    Aguardar carregamento Portal
    Sleep    2

Em Processo de Matrícula, em Encaminhamento, digitar "${Encaminhamento}"
    Input Text    cphContent_txtOpcoesEncaminhamento    ${Encaminhamento}
    Aguardar carregamento Portal
    Sleep    2

Em Processo de Matrícula, em Matrícula Portal, digitar "${matrículaPortal}"
    Input Text    cphContent_txtOpcoesPreMatriculaPortal    ${matrículaPortal}
    Aguardar carregamento Portal
    Sleep    2

Em Processo de Matrícula, em Situação Encaminhamento, selecionar "${situaçãoEncaminhamento}"
    Selecionar a option "${situaçãoEncaminhamento}" no select/dropdown "cphContent_ddlSituacaoFinalEncaminhamento_chosen"
    Aguardar carregamento Portal
    Sleep    2

Em Processo de Matrícula, em Previsão no Encaminhamento, selecionar "${previsaoEncaminhamento}"
    Selecionar a option "${previsaoEncaminhamento}" no select/dropdown "cphContent_lblPrevisaoVagaEncaminhamento"
    Aguardar carregamento Portal
    Sleep    2

Em Processo de Matrícula, em Processamento Manual, selecionar "${processamentoManual}"
    Selecionar a option "${processamentoManual}" no select/dropdown "cphContent_ddlProcessamentoManual_chosen"
    Aguardar carregamento Portal
    Sleep    2
    
Em Processo de Matrícula, em Data Base Idade, informar uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${dataBaseIdade}    31/03${anoAtual}
    Aguardar tela de carregamento
    Sleep    2


Em Processo de Matrícula, em Idade Base EJA, digitar "${Idade}"
    Input Text    cphContent_txtIdadeBaseEJA    ${Idade}
    Aguardar carregamento Portal
    Sleep    2

Em Consultar Processo de Matrícula, em Descrição, inserir Processo de Matrícula Cadastrado
    Input Text    cphContent_txtDescricao    ${Descrição}     
    Sleep    2

Em Processo de Matricula, Clicar em Ações e Editar
    Clicar no campo com id "cphContent_dtlConsulta_A2_0"
    Clicar no campo com id "cphContent_dtlConsulta_lnkEditar_0"

Em Processo de Matrícula, Clicar em Ações e Excluir
    Clicar no campo com id "cphContent_dtlConsulta_A2_0"
    Clicar no campo com id "cphContent_dtlConsulta_lnkExcluir_0"
    

Em Processo de Matrícula, em Editar, inserir a descrição "${descriçãoEditado}"
    Set Suite Variable    ${descriçãoEditado}
    Input Text    cphContent_txtDescricao    ${descriçãoEditado}

Em Consultar Processo de Matrícula, em Descrição, inserir Processo de Matrícula Editado 
    Input Text    cphContent_txtDescricao    ${descriçãoEditado}
    










