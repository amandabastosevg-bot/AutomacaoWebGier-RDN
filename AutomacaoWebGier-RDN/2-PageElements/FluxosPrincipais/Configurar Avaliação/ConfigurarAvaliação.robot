

*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoFormulas}                cphContent_txtFormula
${botaoSalvarFormulas}          cphContent_btnSalvarFormula  
${botaoNovaAvaliacao}           cphContent_btnNovaAvaliacao 
${campoNomeAvaliacao}           cphContent_txtNomeAvaliacao 
${campoSigla}                   cphContent_txtSigla 
${campoMaximo}                  cphContent_txtNotaMaxima  
${campoPeso}                    cphContent_txtPesoNota
${campoIncremento}              cphContent_txtIncremento  
${campoTipo}                    cphContent_ddlTipo
${campoFormulaFinal}    	    cphContent_txtFormulaFechamentoAnual   
${campoReprovacao}              cphContent_txtQtdMaxReprovacaoRecuperacaoFinal   

*** Keywords *** 
Na Matriz Curricular, em Consulta, no grid clicar em Cadastrar Avaliações para a Matriz "${matriz}"
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblGradeCurriculartd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}    ${matriz}
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lnkAvaliacoes_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Cadastrar Avaliações, em Fórmula de Cálculo da Nota (Unidade Letiva), inserir "${formula}"
    Input Text    ${campoFormulas}    ${formula}
    Sleep    1

Em Cadastrar Avaliações, clicar em Salvar Fórmulas 
    Clicar no campo com id "${botaoSalvarFormulas}"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Clicar no campo com id "${botaoNovaAvaliacao}"
    Aguardar tela de carregamento
    
Em Cadastrar Avaliações, em Nome da Avaliação, iserir "${nome}"
    Input Text    ${campoNomeAvaliacao}    ${nome}
    Sleep    1
    
Em Cadastrar Avaliações, em Sigla, iserir "${sigla}"
    Input Text    ${campoSigla}    ${sigla}
    Sleep    1

Em Cadastrar Avaliações, em Nota Máxima, inserir "${nota}"
    Input Text    ${campoMaximo}    ${nota}
    Sleep    1

Em Cadastrar Avaliações, em Peso, inserir "${peso}"
    Input Text    ${campoPeso}    ${peso}
    Sleep    1

Em Cadastrar Avaliações, em Incremento, inserir "${incremento}"
    Input Text    ${campoIncremento}    ${incremento}
    Sleep    1

Em Cadastrar Avaliações, em Tipo, selecionar "${tipo}"
    Selecionar a option "${tipo}" no select/dropdown "${campoTipo}"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_chkUnidadeLetiva_0"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_chkUnidadeLetiva_1"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_chkUnidadeLetiva_2"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_chkUnidadeLetiva_3"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Utiliza cálculo matemático para média das unidades letivas?, slecionar "Sim"
    Clicar no campo com id "cphContent_rbdCalculoMediaUnidadeLetiva_Sim"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Fórmula de Cálculo da Fechamento Final, inserir "${formulaFinal}
    Input Text    ${campoFormulaFinal}    ${formulaFinal}
    Sleep    1
    
Em Cadastrar Avaliações, em Permite recuperação final para alunos acima ou dentro da média mínima?, inserir "Não"
    Clicar no campo com id "cphContent_rdbPermiteRecuperacaoAcimaMediaMinina_Nao"
    Aguardar tela de carregamento

Em Cadastrar Avaliações, em Quantidade de reprovações máximas para realizar a recuperação final, inserir "${reprovacao}"
    Input Text    ${campoReprovacao}    ${reprovacao}
    Sleep    1

Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Semestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_hfIdProgramaCurricularUnidadeLetiva_0"
    Aguardar tela de carregamento


Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Semestre"
    Clicar no campo com id "cphContent_rptUnidadeLetiva_hfIdProgramaCurricularUnidadeLetiva_0"
    Aguardar tela de carregamento
