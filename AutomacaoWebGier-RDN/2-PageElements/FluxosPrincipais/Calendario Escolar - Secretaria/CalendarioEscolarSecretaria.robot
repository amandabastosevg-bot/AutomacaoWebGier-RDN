*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${TipoCalendario}        cphContent_ddlTipoCalendario
${ModeloCalendario}      cphContent_ddlCalendarioModelo
${CampoJustificativaCalendario}    cphContent_ddlCalendarioJustificativa
${CampoModalidadeCalendarioCadastro}    cphContent_ddlTipoEnsino
${CampoModalidadeCalendarioConsulta}    cphContent_ddlModalidadeEnsino
${TipoEstabelecimentoCalendario}    cphContent_ddlTipoEstabelecimento
${CampoPeriodoCalendario}            cphContent_lbPeriodos
${CampoDiaLetivo}                    cphContent_ddlDiaLetivo
${CampoTipoAtividade}         cphContent_ddlTipoAtividade
${campoVigencia}                cphContent_txtVigencia
${campoDataDeFim}            cphContent_txtValidade
${campoCalendario}        cphContent_ddlCalendario
${campoDataInicioAtividade}    cphContent_txtInicioAtividade
${campoDataFimAtividade}    cphContent_txtFimAtividade
${CampoTipoCalendarioConsulta}    cphContent_ddlTipoCalendario_chosen
${CalendarioConsulta}        cphContent_ddlCalendario
${DataInicioEdicao}    cphContent_txtInicioAtividade
${DataDeFimEdicao}    cphContent_txtFimAtividade
${DiaLetivoEdicao}    cphContent_ddlDiaLetivo
${BotaoCopiar}        cphContent_btnCopiar
${BotaoVincularEscola}        cphContent_btnVincularEscola
${SituacaoValidacaoCalendario}    cphContent_ddlSituacao
${GridCalendarioValidacao}    cphContent_dtlConsulta_lbtSelecionar_30
${BotãoAcoesValidacao}    cphContent_dtlConsulta_A2_30
${BotaoVisualizarValidacao}    cphContent_dtlConsulta_lnkVisualizar_30
${BotaoNaoValidar}    cphContent_btnReprovar
${BotaoOkModalMotivo}    cphContent_Mensagem_Padrao_btnOk
${BotaoValidar}    cphContent_btnAprovado
${BotaoHomologar}    cphContent_btnHomologar


*** Keywords ***
Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual}
    Input Text    ${campoVigencia}    01/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${campoDataDeFim}    31/12${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Calendario Escolar, clicar no botão Calcular Dias
    Clicar no campo com id "cphContent_btnCalcularDias"
    Sleep    2

Em Calendario Escolar, em Tipo de Calendario, selecionar "${TipoCalendario}"
    Selecionar a option "${TipoCalendario}" no select/dropdown "cphContent_ddlTipoCalendario"
    Sleep    2

Em Calendario Escolar, no campo Nome, inserir "${campoNome}"
    Input Text    cphContent_txtNome    ${campoNome}

Em Calendario Escolar, no campo Modelo do Calendário, selecionar "${ModeloCalendario}"
    Selecionar a option "${ModeloCalendario}" no select/dropdown "cphContent_ddlCalendarioModelo"
    Sleep    2

Em Calendario Escolar, no campo Justificativa, selecionar "${CampoJustificativaCalendario}"
    Selecionar a option "${CampoJustificativaCalendario}" no select/dropdown "cphContent_ddlCalendarioJustificativa"

Em Calendario Escolar, no campo Detalhes da Justificativa, informar "${detalhesDaJustificativa}"
    Input Text    cphContent_txtJustificativa    ${detalhesDaJustificativa}

Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "${etapadocalendario}"    
    Selecionar a option "${etapadocalendario}" no select/dropdown "${CampoModalidadeCalendarioCadastro}"

Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "${EstabelecimentoCalendario}"
    Selecionar a option "${EstabelecimentoCalendario}" no select/dropdown "${TipoEstabelecimentoCalendario}"


Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos    
    Execute JavaScript   $('#cphContent_lbPeriodos [value="1"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbPeriodos [value="2"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbPeriodos [value="3"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbPeriodos [value="4"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_lbPeriodos").trigger("chosen:updated");
    Sleep    2
Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar as opções "INTEGRAL/ MANHÃ/ TARDE"
    Execute JavaScript   $('#cphContent_lbPeriodos [value="1"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbPeriodos [value="2"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbPeriodos [value="3"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_lbPeriodos").trigger("chosen:updated");
    Sleep    2

Em Calendario Escolar, no campo Resolução, informar "${Resolucao}"
    Input Text    cphContent_txtResolucao    ${Resolucao}

Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "${OpcaoDiaLetivo}"
    Selecionar a option "${OpcaoDiaLetivo}" no select/dropdown "${CampoDiaLetivo}"
    Sleep    2

Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "${tipoAtividade}"
    Selecionar a option "${tipoAtividade}" no select/dropdown "${CampoTipoAtividade}"
    Sleep    2

Em Calendario Escolar, no campo Descrição, informar "${Descricao}"
    Input Text    cphContent_txtDescricao    ${Descricao}

Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${campoDataInicioAtividade}    01/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${campoDataFimAtividade}    31/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "${nomedocalendario}"    
    Selecionar a option "${nomedocalendario}" no select/dropdown "${CalendarioConsulta}"
    Sleep    2

Na consulta do Calendário, no campo Início da Atividade, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${DataInicioEdicao}    01/12${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Na consulta do Calendário, no campo Fim da Atividade, informar uma data do ano letivo corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${DataDeFimEdicao}   01/12${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Na consulta do Calendário, no campo Dia Letivo, selecionar "${diaLetivo}"
    Selecionar a option "${diaLetivo}" no select/dropdown "${DiaLetivoEdicao}"
    Sleep    2

Na consulta do Calendário, no campo Descrição, informar: ${Descricao}
    Input Text    cphContent_txtDescricao    ${Descricao}

Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "${etapamodalidade}" 
    Selecionar a option "${etapamodalidade}" no select/dropdown "${CampoModalidadeCalendarioConsulta}"
    Sleep    2

Na consulta do Calendário, no campo Tipo de Atividade, selecionar a opção "${tipoAtividade}"
    Selecionar a option "${tipoAtividade}" no select/dropdown "tipoAtividade"
    Sleep    2

Na Consulta do Calendario Escolar, clicar no botão Copiar
    Execute JavaScript    document.getElementById("${BotaoCopiar}").click();
    Sleep    2

Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"
    Execute JavaScript    document.getElementById("${BotaoVincularEscola}").click();
    Sleep    2


Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente para dias letivos
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${campoDataInicioAtividade}    02/02${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente para dias letivos
    ${anoAtual}    Get Current Date    result_format=%Y
    Input Text    ${campoDataFimAtividade}    20/12${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Vincular Escola, clicar no CheckBox Todos
    Clicar no campo com id "javascript:setTimeout('__doPostBack(\'ctl00$cphContent$chkEscolasTh\',\'\')', 0)"