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
    Set Test Variable    ${cursoTurma}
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

Em Turma, selecionar SALA TESTE AUTOMAÇÃO NEGATIVO UM 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlGerarClasse_lblNSalaTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  SALA TESTE AUTOMAÇÃO NEGATIVO UM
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