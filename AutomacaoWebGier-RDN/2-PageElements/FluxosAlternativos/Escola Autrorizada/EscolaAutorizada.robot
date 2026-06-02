*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoTipoEstabelecimentoEscolaMatricula}    cphContent_ddlTipoEstabelecimento
${campoEtapaModalidadeEscolaMatricula}        cphContent_ddlModalidade
${campoEscolaEscolaMatricula}                 cphContent_ddlEscola


*** Keywords ***
Em Escola Autorizada A Receber Matrícula, em Tipo de Estabelecimento, selecionar "${tipoEstabelecimento}"
    Selecionar a option "${tipoEstabelecimento}" no select/dropdown "${campoTipoEstabelecimentoEscolaMatricula}"
    Aguardar tela de carregamento

Em Escola Autorizada A Receber Matrícula, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidadeEscolaMatricula}"
    Aguardar tela de carregamento

Em Escola Autorizada A Receber Matrícula, em Ano Letivo, selecionar "${anoLetivo}"
    Selecionar a option "${anoLetivo}" no select/dropdown "cphContent_ddlAnoLetivo"    