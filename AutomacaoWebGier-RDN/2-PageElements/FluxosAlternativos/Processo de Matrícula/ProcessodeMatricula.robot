*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${dataPortaria}    cphContent_txtDataPortaria
${dataIníc.Lanç.Vagas}    cphContent_txtIPrevVagas
${dataFim.Lanç.Vagas}    cphContent_txtFPrevVagas
${dataIníc.Pré-Matrícula}    cphContent_txtInicioPreMatricula
${dataFim.Pré-Matrícula}    cphContent_txtFimPreMatricula
${dataBaseIdade}    cphContent_txtDataBaseCalculoIdade

*** Keywords *** 
Em Processo de Matrícula, em Data Portaria, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataPortaria}    02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Data Portaria, inserir uma data inválida
    Set Suite Variable    ${dataPortaria}
    Input Text    cphContent_txtDataPortaria  "00/00/0000"   
    Fechar o modal de calendário
    
Em Processo de Matrícula, em Portaria, inserir "Teste Processo de Matrícula Automação"
    Input Text    cphContent_txtPortaria    "Teste Processo de Matrícula Automação"   
    Sleep    2

Em Processo de Matrícula, em Descrição, digitar a descrição "Teste Processo de Matrícula"
    Input Text    cphContent_txtDescricao    "Teste Processo de Matrícula"
    Sleep    2

Em Processo de Matrícula, em Origem das Vagas, selecionar "${Vagas Reais}"
   Selecionar a option "${Vagas Reais}" no select/dropdown "cphContent_lblOrigemVagas"
   Aguardar tela de carregamento

Em Processo de Matrícula, em Iníc. Lanç.Vagas, inserir uma data inválida
    Set Suite Variable    ${dataIníc.Lanç.Vagas}
    Input Text    cphContent_txtIPrevVagas    "00/00/0000"
    Fechar o modal de calendário

Em Processo de Matrícula, em Iníc. Lanç.Vagas, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataIníc.Lanç.Vagas}    02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Fim Lanç. Vagas, inserir uma data inválida
    Set Suite Variable    ${dataFim.Lanç.Vagas}
    Input Text    cphContent_txtFPrevVagas   "00/00/0000"
    Fechar o modal de calendário

Em Processo de Matrícula, em Fim Lanç Vagas, inserir ano anterior ao corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    ${anoAnterior}    Evaluate    ${anoAtual}-1
    Input Text    ${dataFim.Lanç.Vagas}     23/12${anoAnterior}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Fim Lanç. Vagas, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataFim.Lanç.Vagas}    02/02${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Iníc. Pré-Matrícula, inserir uma data inválida
    Set Suite Variable    ${dataFim.Lanç.Vagas}
    Input Text    cphContent_txtInicioPreMatricula   "00/00/0000"
    Aguardar carregamento Portal

Em Processo de Matrícula, em Iníc. Pré-Matrícula, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataIníc.Pré-Matrícula}    02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Fim Pré-Matrícula, inserir uma data inválida
    Set Suite Variable    ${dataFim.Lanç.Vagas}
    Input Text    cphContent_txtFimPreMatricula   "00/00/0000"
    Aguardar carregamento Portal

Em Processo de Matrícula, em Fim Pré-Matrícula, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataFim.Pré-Matrícula}   02/01${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, em Matrícula Excedente, selecionar "${MatriculaExcedente}"
    Selecionar a option "${MatriculaExcedente}" no select/dropdown "cphContent_ddlPermiteMatriculaExcedente"
Em Processo de Matrícula, em Data Base Idade, inserir uma data inválida
    Set Suite Variable    ${dataBaseIdade}
    Input Text    cphContent_txtDataBaseCalculoIdade    "00/00/0000"
    Aguardar tela de carregamento
    Fechar o modal de calendário
    
Em Processo de Matrícula, em Data Base Idade, inserir uma data do ano corrente
    ${anoAtual}    Get Current Date    result_format=%Y
    Set Suite Variable    ${anoAtual} 
    Input Text    ${dataBaseIdade}   02/06${anoAtual}
    Aguardar tela de carregamento
    Fechar o modal de calendário

Em Processo de Matrícula, Clicar em Adicionar
    Clicar no campo com id "cphContent_btnAdicionarTipoEstabelecimento"
    Aguardar tela de carregamento