*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***

*** Keywords *** 
Em Turma, Clicar em Nova Turma Regular
    Clicar no campo com id "cphContent_btnCad"

Em Turma, em Etapa/Modalidade, selecionar "${etapaModalidadeTurma}"
    Set Test Variable    ${etapaModalidadeTurma}
    Selecionar a option "${etapaModalidadeTurma}" no select/dropdown "cphContent_ddlTipoEnsino"
    Aguardar carregamento Portal

Em Turma, em Curso, selecionar "${cursoTurma}"
    Selecionar a option "${cursoTurma}" no select/dropdown "cphContent_ddlCurso"    
    Aguardar carregamento Portal
    
Em Turma, em Ciclo, selecionar "${Ciclo}"
    Set Suite Variable    ${Ciclo}
    Selecionar a option "${Ciclo}" no select/dropdown "cphContent_ddlCiclo"
    Aguardar carregamento Portal

Em Turma, em Periodo, selecionar "${Periodo}"
    Set Test Variable    ${Periodo}
    Selecionar a option "${Periodo}" no select/dropdown "cphContent_ddlPeriodo"
    Aguardar carregamento Portal

Em Turma, selecionar a Turma "${Turma}"
    Selecionar a option "${Turma}" no select/dropdown "cphContent_ddlTurma"
    Aguardar carregamento Portal
   
Em Turma, selecionar o calendário "${calendarioTurma}"
    Set Suite Variable    ${calendarioTurma}
    Selecionar a option "${calendarioTurma}" no select/dropdown "cphContent_ddlCalendarioEscola"
    Aguardar carregamento Portal

Em Turma, em Tipo da Turma para Sed, selecionar "${sed}"
    Selecionar a option "${sed}" no select/dropdown "cphContent_ddlTurmaSed"
    Aguardar tela de carregamento
    
Em Turma, em Grade de Aula, selecionar "${gradeAula}"
    Set Suite Variable    ${gradeAula}
    Selecionar a option "${gradeAula}" no select/dropdown "cphContent_ddlCalendarioPadrao"
    Aguardar carregamento Portal
    
    
Em Turma, em Programa Curricular, selecionar "${programaCurricular}"
    Set Suite Variable    ${programaCurricular}
    Selecionar a option "${programaCurricular}" no select/dropdown "cphContent_ddlProgramaCurricular"
    Aguardar carregamento Portal

Em Turma, selecionar SALA TESTE AUTOMAÇÃO
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlGerarClasse_lblNSalaTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  SALA DE AULA AUTOMACAO 1
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlGerarClasse_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END
    
Em Turma, selecionar SALA TESTE AUTOMAÇÃO DOIS
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlGerarClasse_lblNSalaTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  SALA DE AULA AUTOMACAO 2
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlGerarClasse_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Turma, em Proposta de Atendimento, inserir a quantidade "${propostadeAtendimento}"
    Input Text    cphContent_txtCapacidadeInformada    ${propostadeAtendimento}
    Sleep    2


Em Turma, em Professor Responsável, selecionar o primeiro professor da lista 
    Clicar no campo com id "cphContent_dtlProfessor_lbtSelecionar_0"
    Aguardar carregamento Portal
    Sleep    2

Em Turma, na Consulta, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCodClassse_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  EF1C-M
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Turma, na Consulta, clicar em Ações e Editar 
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCodClassse_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}    EF1C-M
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Turma, na Consulta, clicar em Ações e Excluir
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCodClassse_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  EF1C-M
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

 

Em Turma, na Consulta, clicar em Alocar Professor
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCodClassse_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  EF1C-M
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

    Clicar no campo com id "cphContent_btnAlocarProfessor"
    Aguardar tela de carregamento

Em Turma, em Componente Curricular, selecionar "${componente}"
    Selecionar a option "${componente}" no select/dropdown "cphContent_ddlComboCurricular"
    Aguardar tela de carregamento
    
Em Turma, em Professor, selecionar "${professor}"    
    Selecionar a option "${professor}" no select/dropdown "cphContent_ddlProfessor"
    Aguardar tela de carregamento

Clicar em Visualizar Grade
    Clicar no campo com id "cphContent_btnGerarGrade"    
    Aguardar tela de carregamento
    
