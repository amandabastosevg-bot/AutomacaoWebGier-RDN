
*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoValidaDe}                     cphContent_txtValidaDe
${campoValidaAte}                    cphContent_txtValidaAte
${campoNomeMatriz}                   cphContent_txtNomeMatriz
${campoDiasPosteriores}              cphContent_txtAlterarAvaliacaoInativo
${campoConceitoFinal}                cphContent_txtDescricaoConceitoFinal 
${campoRetencao}                     cphContent_txtComponentesRetencao
${campoConceitoMinimo}               cphContent_txtConceitoMinimoAprovacao
${campoDescricaoAprovado}            cphContent_txtDescricaoAprovacao  
${campoDescricapReprovado}           cphContent_txtDescricaoReprovacao
${campoFrequenciaMinima}             cphContent_txtFrequenciaMinima
${campoSemanas}                      cphContent_txtSemanas
${campoSiglaPresenca}                cphContent_txtSiglaPresenca  
${campoSiglaFalta}                   cphContent_txtSiglaFalta
${campoAlertaVerde}                  cphContent_txtAlertaVerde
${campoAlertaAmarelo}                cphContent_txtAlertaAmarelo
${campoAlertaVermelho}               cphContent_txtAlertaVermelho
${campodiasNaoComparecimento}        //li[@class='item'][contains(.,'Quantidade de dias não comparecimento')]
${campodiasAbandono}                 cphContent_txtDiasAbandono 
${campolancamentoRetroativo}         cphContent_txtDiasLancamentoRetroativo     
${checkBoxBoletimEscolar}            cphContent_cblBlocosAtasResultados_0 
${checkBoxFrequencia}                cphContent_cblBlocosAtasResultados_1
${checkBoxQuestionario}              cphContent_cblBlocosAtasResultados_2
${campoaulasSemanais}                cphContent_txtQtdAulaSemanal 
${campoAilasObrigatoriasPorDia}      cphContent_txtQtdAulaObrigatoriaDia
${campoQuantidadeMinima}             cphContent_txtQuantidadeAtividadeProdutiva 
${campoGradeHorariaPorComponente}    cphContent_ddlGradeHorariaPorComponente
${campoPesquisaMatriz}               cphContent_txtGradeCurricular
${campoAcoesMatriz}                  cphContent_dtlMatrizCurricular_A2_0  
${campoAcoesEditarMatriz}            cphContent_dtlMatrizCurricular_lnkEditar_0 
${campoAcoesCopiaMatriz}             cphContent_dtlMatrizCurricular_lnkCopiaMatriz_0
${campoAcoesExluirMatriz}            cphContent_dtlMatrizCurricular_lnkExcluir_0 
${campoModeloAtaFinal}               cphContent_ddlRelatorioAtaFinal  
${campoOrdem}                        cphContent_txtOrdemAtaResultados
${campoAssimilacao}                  cphContent_ddlAssimilacao  
${campoCodigo}                       cphContent_txtCodigo
${campoPergunta}                     cphContent_txtPergunta   
${campoTipo}                         cphContent_ddlTipo
${campoQuestionario}                 cphContent_ddlQuestionario

*** Keywords *** 
Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Execute JavaScript  document.getElementById("${campoValidaDe}").click();
    Input Text    ${campoValidaDe}    01/01${anoAtual}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    ${ano}     Get Current Date    result_format=%Y
    Execute JavaScript    document.getElementById("${campoValidaAte}").click();
    Input Text    ${campoValidaAte}    31/12${ano}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Nome da Matriz Curricular, digitar "${nomeMatriz}"
    Execute JavaScript  document.getElementById("${campoNomeMatriz}").click();
    Set Test Variable    ${nomeMatriz}
    Input Text    ${campoNomeMatriz}    ${nomeMatriz}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "cphContent_ddlTipoEnsino"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Curso, selecionar "${curso}"
    Selecionar a option "${curso}" no select/dropdown "cphContent_ddlCurso"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Ciclo, selecionar "${ciclo}"
    Selecionar a option "${ciclo}" no select/dropdown "cphContent_ddlAnoCiclo"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Progressão Parcial, selecionar "${progressaoParcial}"
    Selecionar a option "${progressaoParcial}" no select/dropdown "cphContent_ddlProgressaoParcial"
    Aguardar tela de carregamento
    Sleep    5

Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "${gradeHoraria}"
    Execute JavaScript   $('#cphContent_ddlGradeHorariaPorComponente [value="0"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlGradeHorariaPorComponente").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1
  
Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "${componenteCurricular}"
    Execute JavaScript   $('#cphContent_ddlInscricaoPorComponente [value="0"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlInscricaoPorComponente").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Periodo de Avaliação, selecionar "${periodoDeAvaliacao}"
    Selecionar a option "${periodoDeAvaliacao}" no select/dropdown "cphContent_ddlPeriodoAvaliacao"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Tipo de Avaliação, selecionar "${tipoDeAvaliacao}"
    Selecionar a option "${tipoDeAvaliacao}" no select/dropdown "cphContent_ddlConceitoTipo"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Dias Posteriores, digitar "${diasPosteriores}"
    Execute JavaScript  document.getElementById("${campoDiasPosteriores}").click();
    Input Text    ${campoDiasPosteriores}    ${diasPosteriores}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Formato da Grade Horária, selecionar "${formatoGradeHoraria}"
    Selecionar a option "${formatoGradeHoraria}" no select/dropdown "cphContent_ddlGradeHoraria"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Conceito Final, digitar "${conceitoFinal}"
    Execute JavaScript  document.getElementById("${campoConceitoFinal}").click();
    Input Text    ${campoConceitoFinal}    ${conceitoFinal}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Comp. x Retenção, digitar "${componenteRetencao}"
    Execute JavaScript  document.getElementById("${campoRetencao}").click();
    Input Text    ${campoRetencao}    ${componenteRetencao}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Conceito Mínimo, digitar "${conceitoMinimo}"
    Execute JavaScript  document.getElementById("${campoConceitoMinimo}").click();
    Input Text    ${campoConceitoMinimo}    ${conceitoMinimo}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "${conceito}"
    Input Text    cphContent_txtConceitoMinimoAprovacaoFechamento    ${conceito}
    Sleep    2    


Na Matriz Curricular, em Descrição Aprovado, digitar "${descricapAprovado}"
    Execute JavaScript  document.getElementById("${campoDescricaoAprovado}").click();
    Input Text    ${campoDescricaoAprovado}    ${descricapAprovado}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Descrição Reprovado, digitar "${descricaoReprovado}"
    Execute JavaScript  document.getElementById("${campoDescricapReprovado}").click();
    Input Text    ${campoDescricapReprovado}    ${descricaoReprovado}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Frequência Mínima é utilizada para Aprovar/Reprovar no Componente Curricular? Selecionar "${frequenciaUtilizada}"
    Selecionar a option "${frequenciaUtilizada}" no select/dropdown "cphContent_ddlFrequenciaMinima"
    Aguardar tela de carregamento
    Sleep    1

    
Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "${tipoDeFrequencia}"
    Selecionar a option "${tipoDeFrequencia}" no select/dropdown "cphContent_ddlTipoFrequencia"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Frequência Mínima, digitar "${frequenciaMinima}"
    Execute JavaScript  document.getElementById("${campoFrequenciaMinima}").click();
    Input Text    ${campoFrequenciaMinima}    ${frequenciaMinima}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Semanas, digitar "${semanas}"
    Execute JavaScript  document.getElementById("${campoSemanas}").click();
    Input Text    ${campoSemanas}    ${semanas}
    Aguardar tela de carregamento 
    Sleep    1   

Na Matriz Curricular, em Carga Horária, selecionar "${cargaHoraria}"
    Selecionar a option "${cargaHoraria}" no select/dropdown "cphContent_ddlTipoCarga"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Sigla para Presença, digitar "${siglaPresenca}"
    Execute JavaScript  document.getElementById("${campoSiglaPresenca}").click();
    Input Text    ${campoSiglaPresenca}    ${siglaPresenca}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, Sigla para Falta, digitar "${siglaFalta}"
    Execute JavaScript  document.getElementById("${campoSiglaFalta}").click();
    Input Text    ${campoSiglaFalta}    ${siglaFalta}
    Aguardar tela de carregamento 
    Sleep    1

Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtDiasNaoComparecimento").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Quantidade de dias abandono, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtDiasAbandono").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtDiasLancamentoRetroativo").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Execute JavaScript    document.getElementById("${checkBoxBoletimEscolar}").click();
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "${tipoFrequencia}"
    Selecionar a option "${tipoFrequencia}" no select/dropdown "cphContent_ddlTipoComponente"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "${areaConhecimento}"
    Selecionar a option "${areaConhecimento}" no select/dropdown "cphContent_ddlAreaConhecimento"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "${componenteCurricular}"
    Selecionar a option "${componenteCurricular}" no select/dropdown "cphContent_ddlComponenteCurricular"
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Ata de Resultados, selecionar "${ataResultados}"
    Selecionar a option "${ataResultados}" no select/dropdown "cphContent_ddlAtaResultados"
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Aulas Semanais, digitar "${semanas}"
    Execute JavaScript    document.getElementById("${campoaulasSemanais}").click();
    Input Text    ${campoaulasSemanais}    ${semanas}
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "${dias}"
    Execute JavaScript     document.getElementById("${campoAilasObrigatoriasPorDia}").click();
    Input Text    ${campoAilasObrigatoriasPorDia}    ${dias}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Modular, selecionar "${modular}"
    Selecionar a option "${modular}" no select/dropdown "cphContent_ddlModular"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Calcula Falta, selecionar "${calculaFalta}"
    Selecionar a option "${calculaFalta}" no select/dropdown "cphContent_ddlCalculaFaltaFinal"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Utiliza Oficina, selecionar "${oficina}"
    Selecionar a option "${oficina}" no select/dropdown "cphContent_ddlUtilizaOficina"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Tipo de Conceito, selecionar "${tipoDeConceito}"
    Selecionar a option "${tipoDeConceito}" no select/dropdown "cphContent_ddlTConceitoDisciplina"
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Calcula Nota, selecionar "${nota}"
    Selecionar a option "${nota}" no select/dropdown "cphContent_ddlCalculaNotaFinal"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "${fonteAtividadProdutiva}"
    Selecionar a option "${fonteAtividadProdutiva}" no select/dropdown "cphContent_ddlFonteAtividadeProdutiva"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Quantidade Mínima, digitar "${quantidadeMinima}"
    Input Text    ${campoQuantidadeMinima}    ${quantidadeMinima}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "${assimilacaoObjetoConhecimento}"
    Selecionar a option "${assimilacaoObjetoConhecimento}" no select/dropdown "cphContent_ddlAssimilacao"
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Utilização do Relatório Descritivo, selecionar "${relatorioDescritivo}"
    Selecionar a option "${relatorioDescritivo}" no select/dropdown "cphContent_ddlUtilizaRelatorioDescritivo"
    Aguardar tela de carregamento
    Sleep    1

Verificar se a tela foi direcionada a tela de consulta da Matriz Curricular
    Wait Until Page Contains Element    ${campoPesquisaMatriz}

Na Matriz Curricular, em Consulta, pesquisar a Matriz Curricular cadastrada    
    Input Text    ${campoPesquisaMatriz}    ${nomeMatriz}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Consulta, no grid clicar em editar    
    Execute JavaScript  document.getElementById("${campoAcoesMatriz}").click();
    Execute JavaScript  document.getElementById("${campoAcoesEditarMatriz}").click();
    Aguardar tela de carregamento
    Sleep    1
    
Na Matriz Curricular, em Consulta, no grid clicar na ação Criar Cópia da Matriz
    Execute JavaScript  document.getElementById("${campoAcoesMatriz}").click();
    Execute JavaScript  document.getElementById("${campoAcoesCopiaMatriz}").click();
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Nome da Matriz Curricular editar, digitar "${nomeMatrizEditado}"
    Execute JavaScript  document.getElementById("${campoNomeMatriz}").click();
    Set Test Variable    ${nomeMatrizEditado}
    Input Text    ${campoNomeMatriz}    ${nomeMatrizEditado}
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Currilar, em Consulta, pesquisar a Matriz Curricular cadastrada editada "${matrizEdicaoAposCopia}"
    Input Text    ${campoPesquisaMatriz}    ${matrizEdicaoAposCopia}
    Aguardar tela de carregamento
    Sleep    1    


Na Matriz Curricular, em Nome da Matriz Curricular Copia, digitar "${nomeDaMatrizCopia}"
    Execute JavaScript  document.getElementById("${campoNomeMatriz}").click();
    Set Test Variable    ${nomeDaMatrizCopia}
    Input Text    ${campoNomeMatriz}    ${nomeDaMatrizCopia}
    Aguardar tela de carregamento
    Sleep    1


Na Matriz Currilar, em Consulta, pesquisar a Matriz Curricular cadastrada copiada 
    Input Text    ${campoPesquisaMatriz}    ${nomeDaMatrizCopia}
    Aguardar tela de carregamento
    Sleep    1    

Na Matriz Curricular, em Consulta, no grid clicar em excluir    
    Execute JavaScript  document.getElementById("${campoAcoesMatriz}").click();
    Execute JavaScript  document.getElementById("${campoAcoesExluirMatriz}").click();
    Aguardar tela de carregamento
    Sleep    1    

Na Matriz Curricular, em Curso, selecionar Educação Especial Exclusiva
    Execute JavaScript   $('#cphContent_ddlCurso [value="15"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCurso").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    3

Na Matriz Curricular, em Ciclo, selecionar Educação Especial Exclusiva    
    Execute JavaScript   $('#cphContent_ddlAnoCiclo [value="71"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlAnoCiclo").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Curso, selecionar Atendimento Educacional Especializado
    Execute JavaScript   $('#cphContent_ddlCurso [value="16"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlCurso").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    3

Na Matriz Curricular, em Ciclo, selecionar Atendimento Educacional Especializado
    Execute JavaScript   $('#cphContent_ddlAnoCiclo [value="72"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_ddlAnoCiclo").trigger("chosen:updated");
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtAlertaVerde").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtAlertaAmarelo").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "${faixa}"
    Execute JavaScript    document.querySelector("#cphContent_txtAlertaVermelho").value = "${faixa}";
    Aguardar tela de carregamento
    Sleep    1   

Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "${modelo}"
    Selecionar a option "${modelo}" no select/dropdown "${campoModeloAtaFinal}"
    Sleep    1   

Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Execute JavaScript    document.getElementById("${checkBoxFrequencia}").click();
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 
    Execute JavaScript    document.getElementById("${checkBoxQuestionario}").click();
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em Ordem, digitar "${ordem}"
    Input Text    ${campoOrdem}    ${ordem}

Na Matriz Curricular, em Assimilação dos Campos de Experiências, selecionar "${assimilacao}"
    Selecionar a option "${assimilacao}" no select/dropdown "${campoAssimilacao}"
    Aguardar tela de carregamento
    Sleep    1

Na Matriz Curricular, em campos de Experiência, clicar em ações "Questionários Avaliativo"
    FOR     ${index}    IN RANGE    0    5
    ${busca}    Set Variable    cphContent_dtlCadMatrizCurri_lblComponenteCurriculartd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     CAMPOS DE EXPERIÊNCIA(¹)     
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlCadMatrizCurri_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlCadMatrizCurri_lnkQuestionario_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Na Matriz Curricular, em código, digitar "${codigo}"
    Input Text   ${campoCodigo}    ${codigo}

Na Matriz Curricular, em Pergunta inserir "${pergunta}"
    Input Text    ${campoPergunta}    ${pergunta}

Na Matriz Curricular, em Tipo, digitar "${tipo}"    
    Selecionar a option "${tipo}" no select/dropdown "${campoTipo}"
    Aguardar tela de carregamento    

Na Matriz Curricular, em Questionário, selecionar "${questionario}"
    Selecionar a option "${questionario}" no select/dropdown "${campoQuestionario}"
    Aguardar tela de carregamento    