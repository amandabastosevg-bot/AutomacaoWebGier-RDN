*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoEtapaModalidadeConfRegAula}        cphContent_ddlTipo
${campoLayouConfRegAula}                  cphContent_ddlLayout  

*** Keywords ***

Clicar em Cadastrar Configuração
    Clicar no campo com id "$cphContent_btnCadastroConfiguracao"
    Aguardar tela de carregamento

Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "${etapaModalidade}"
    Selecionar a option "${etapaModalidade}" no select/dropdown "${campoEtapaModalidadeConfRegAula}"
    Aguardar tela de carregamento

Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "${layout}"
    Selecionar a option "${layout}" no select/dropdown "${campoLayouConfRegAula}"
    Aguardar tela de carregamento