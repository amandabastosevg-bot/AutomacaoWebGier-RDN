*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoEtapaModalidade}                  cphContent_ddlEtapaModalidade
${campoProfessor}                        cphContent_ddlProfessor
${campoTurma}                            cphContent_ddlClasse


*** Keywords ***

No controle de frequência, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidade}"
    Aguardar tela de carregamento

No controle de frequência, em Professor, selecionar "${professor}"
    Selecionar a option "${professor}" no select/dropdown "${campoProfessor}"
    Aguardar tela de carregamento
 
No controle de frequência, em Turma, selecionar "${turma}"
    Selecionar a option "${turma}" no select/dropdown "${campoTurma}"
    Aguardar tela de carregamento