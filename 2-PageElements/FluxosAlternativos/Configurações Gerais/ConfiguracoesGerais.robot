*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${AdicionarCodigo}     cphContent_btAdicionarCodigo
${DadosResponsavel}    cphContent_lblCustomizadoResponsaveisRetirada
${botaoExcluirConfiracoesGerais}    cphContent_dtlConsulta_lnkExcluir_7

*** Keywords ***
Em Configurações Gerais, Em Modelo de Código de Turma - Customizar o Formato do Código?, selecionar "${customizarCodigo}"
    Clicar no campo com id "cphContent_rdlTipoCodificacaoTurma_1"

Em Configurações Gerais, Em Tipo de Turma, selecionar "${TipodeTurma}"
    Selecionar a option "${TipodeTurma}" no select/dropdown "cphContent_ddlTipoTurma"
    Aguardar tela de carregamento

Em Configurações Gerais, Em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "cphContent_ddlTiposEnsino"
    Aguardar tela de carregamento

Em Configurações Gerais, Em Cursos, selecionar "${Curso}"
    Selecionar a option "${Curso}" no select/dropdown "cphContent_ddlCursos"
    Aguardar tela de carregamento

Em Configurações Gerais, Em Modelo, inserir "${Modelo}"
    Input Text    cphContent_txModelo    ${Modelo}

Em Configurações Gerais, Clicar em Inserir
    Wait Until Element Is Visible    ${AdicionarCodigo}
    Execute JavaScript  document.getElementById("${AdicionarCodigo}").click(); 
    Aguardar tela de carregamento
