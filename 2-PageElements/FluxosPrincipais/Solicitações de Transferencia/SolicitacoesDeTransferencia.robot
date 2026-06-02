*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoDe}            txtDe
${campoAte}           txtAte 

*** Keywords ***
Em Solicitações de Transferência, em Escola, selecionar "${escola}"
    Selecionar a option "${escola}" no select/dropdown "ddlEscola"
    Aguardar tela de carregamento

Em Solicitações de Transferência, em De, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoDe}    01/01${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1


Em Solicitações de Transferência, em Até, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoAte}    24/07${anoAtual}
    Fechar o modal de calendário
    Aguardar tela de carregamento
    Sleep    1

Em Solicitações de Transferência, em Tipo de Solicitação, selecionar "Recebidas"
    Clicar no campo com id "rbtTipoSolicitacao_1"    
    Aguardar tela de carregamento


