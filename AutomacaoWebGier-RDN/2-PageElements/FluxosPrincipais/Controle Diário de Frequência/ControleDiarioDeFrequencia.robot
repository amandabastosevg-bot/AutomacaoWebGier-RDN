*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoEtapaModalidadeFrequencia}        cphContent_ddlEtapaModalidade
${campoProfessorFrequencia}              cphContent_ddlProfessor
${campoTurmaFrequencia}                  cphContent_ddlClasse
${campoDataFrequencia}                   cphContent_txtSemana
${campoTipoAvaliacaoFrequencia}          cphContent_ddlTipoAvaliacao
${campoTituloDiarioFrequencia}           cphContent_txtTitulo
${campoDescricaoDiarioFrequencia}        ctl00$cphContent$txtDescricao
${campoDiarioBordo}                      cphContent_dtlFrequencia_btnDiario_0



*** Keywords ***
No controle de frequência, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidadeFrequencia}"
    Aguardar tela de carregamento

No controle de frequência, em Professor, selecionar "${professor}"
    Selecionar a option "${professor}" no select/dropdown "${campoProfessorFrequencia}"
    Aguardar tela de carregamento

No controle de frequência, em Turma, selecionar "${turma}"
    Selecionar a option "${turma}" no select/dropdown "${campoTurmaFrequencia}"
    Aguardar tela de carregamento


Iniciar as aulas na semana
    Wait Until Element Is Enabled     cphContent_dtlDiaSemanaLabel_lkbIniciar_6
        
    ${aulaNaoFoiIniciada}    Run Keyword And Return Status    Wait Until Element Is Enabled    //a[contains(@id,'6')][@title='Iniciar Aula'][contains(.,'Iniciar')]
    
    FOR    ${counter}    IN RANGE    5 
        IF    ${aulaNaoFoiIniciada}
            Execute JavaScript  document.getElementById("cphContent_dtlDiaSemanaLabel_lkbIniciar_6").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END

    Wait Until Element Is Enabled     cphContent_dtlDiaSemanaLabel_lkbIniciar_5
    Execute JavaScript  document.getElementById("cphContent_dtlDiaSemanaLabel_lkbIniciar_5").click();
    Aguardar tela de carregamento

    Wait Until Element Is Enabled     cphContent_dtlDiaSemanaLabel_lkbIniciar_4
    Execute JavaScript  document.getElementById("cphContent_dtlDiaSemanaLabel_lkbIniciar_4").click();
    Aguardar tela de carregamento

    Wait Until Element Is Enabled     cphContent_dtlDiaSemanaLabel_lkbIniciar_3
    Execute JavaScript  document.getElementById("cphContent_dtlDiaSemanaLabel_lkbIniciar_3").click();
    Aguardar tela de carregamento

Retirar as faltas marcadas, caso houver
    FOR    ${indexAlunos}    IN RANGE    0    6
        ${buscaAlunoFrequente}    Run Keyword And Return Status    Element Attribute Value Should Be    cphContent_dtlFrequencia_liNChamada_${indexAlunos}    style    width: 25px; text-align: center; background-color: rgb(10, 150, 13); padding-left: 0px !important;
        IF    ${buscaAlunoFrequente}
            FOR    ${indexDiaSemana}    IN RANGE    0    7
                ${campoMarcacaoAula}    Set Variable    cphContent_dtlFrequencia_dtlDiaSemana_${indexAlunos}_dtlMarcarAulas_${indexDiaSemana}_btnFrequencia_0 
                ${validacaoCampoAulaMarcada}    Run Keyword And Return Status    Element Attribute Value Should Be     ${campoMarcacaoAula}    style    background-image: url("../../Recursos/images/Frequencia/btnFaltaAplicada.png"); border: none; height: 22px; width: 22px;
                IF    ${validacaoCampoAulaMarcada}
                    Sleep    0.5
                    Execute JavaScript  document.getElementById("${campoMarcacaoAula}").click();
                    Aguardar tela de carregamento
                END
            END
        END  
    END
    Aguardar tela de carregamento

Cancelar as aulas abertas, caso houver
    FOR    ${index}    IN RANGE    0    6
        ${campoIniciarAula}    Set Variable    cphContent_dtlDiaSemanaLabel_lkbIniciar_${index}
        ${verificarSeAulaFoiIniciada}    Run Keyword And Return Status    Element Should Contain    ${campoIniciarAula}    Cancelar
        IF    ${verificarSeAulaFoiIniciada}
            Execute JavaScript  document.getElementById("${campoIniciarAula}").click();
            Aguardar tela de carregamento
        END
    END
    Aguardar tela de carregamento
    Aguardar tela de carregamento
    Sleep    5

Registrar faltas para os 2 primeiros alunos frequentes
    @{reverse_list1}    Evaluate  list(range(6,2,-1))
    FOR    ${reverseNumber}    IN    @{reverse_list1}
        Sleep    1
        Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_0_dtlMarcarAulas_${reverseNumber}_btnFrequencia_0").click();
        Aguardar tela de carregamento        
    END

    @{reverse_list2}    Evaluate  list(range(6,3,-1))
    FOR    ${reverseNumber}    IN    @{reverse_list2}
        Sleep    1
        Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_1_dtlMarcarAulas_${reverseNumber}_btnFrequencia_0").click();
        Aguardar tela de carregamento        
    END

    Sleep    6


Registrar faltas para os 4 primeiros alunos frequentes
    @{reverse_list1}    Evaluate  list(range(6,2,-1))
    FOR    ${reverseNumber}    IN    @{reverse_list1}
        Sleep    1
        Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_0_dtlMarcarAulas_${reverseNumber}_btnFrequencia_0").click();
        Aguardar tela de carregamento        
    END

    @{reverse_list2}    Evaluate  list(range(6,3,-1))
    FOR    ${reverseNumber}    IN    @{reverse_list2}
        Sleep    1
        Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_1_dtlMarcarAulas_${reverseNumber}_btnFrequencia_0").click();
        Aguardar tela de carregamento        
    END

    @{reverse_list3}    Evaluate  list(range(6,4,-1))
    FOR    ${reverseNumber}    IN    @{reverse_list3}
        Sleep    1
        Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_2_dtlMarcarAulas_${reverseNumber}_btnFrequencia_0").click();
        Aguardar tela de carregamento        
    END

    Sleep    1
    Execute JavaScript  document.getElementById("cphContent_dtlFrequencia_dtlDiaSemana_3_dtlMarcarAulas_6_btnFrequencia_0").click();
    Aguardar tela de carregamento 

    Sleep    6


Verificar se o primeiro aluno possui 4 faltas e frequencia 0
    Wait Until Element Is Visible    cphContent_dtlFrequencia_lblTotalFaltas_0
    Element Text Should Be    cphContent_dtlFrequencia_lblTotalFaltas_0    4
    Element Text Should Be    cphContent_dtlFrequencia_lblPercentualLi_0    0

Verificar se o segundo aluno possui 3 faltas e frequencia 25
    Element Text Should Be    cphContent_dtlFrequencia_lblTotalFaltas_1    3
    Element Text Should Be    cphContent_dtlFrequencia_lblPercentualLi_1    25

Verificar se o terceiro aluno possui 2 faltas e frequencia 50
    Element Text Should Be    cphContent_dtlFrequencia_lblTotalFaltas_2    2
    Element Text Should Be    cphContent_dtlFrequencia_lblPercentualLi_2    50

Verificar se o quarto aluno possui 1 falta e frequencia 75
    Element Text Should Be    cphContent_dtlFrequencia_lblTotalFaltas_3    1
    Element Text Should Be    cphContent_dtlFrequencia_lblPercentualLi_3    75

Verificar se o quinto aluno possui 0 faltas e frequencia 100
    Element Text Should Be    cphContent_dtlFrequencia_lblTotalFaltas_4    0
    Element Text Should Be    cphContent_dtlFrequencia_lblPercentualLi_4    100

Verificar se um aluno que não esteja matriculado possui as faltas bloqueadas

    Wait Until Element Is Visible    cphContent_dtlFrequencia_liNChamada_0
    FOR    ${indexAlunos}    IN RANGE    0    30
        ${buscaAlunoRemanejado}    Run Keyword And Return Status    Element Attribute Value Should Be    cphContent_dtlFrequencia_liNChamada_${indexAlunos}    style    width: 25px; text-align: center; background-color: rgb(2, 121, 106); padding-left: 0px !important;
        IF    ${buscaAlunoRemanejado}
            FOR    ${indexDiaSemana}    IN RANGE    0    6
                ${campoMarcacaoAula}    Set Variable    cphContent_dtlFrequencia_dtlDiaSemana_${indexAlunos}_dtlMarcarAulas_${indexDiaSemana}_btnFrequencia_0 
                ${validacaoCampoAulaInativa}    Element Should Be Disabled    ${campoMarcacaoAula} 
                IF    ${validacaoCampoAulaInativa}
                    Log    Ok
                    Exit For Loop
                END
            END
        END  
    END

Desmarcar as faltas registradas
    Retirar as faltas marcadas, caso houver


Clicar em Avaliações
    Clicar no campo com id "cphContent_btnAvaliacoes"    
    Aguardar tela de carregamento