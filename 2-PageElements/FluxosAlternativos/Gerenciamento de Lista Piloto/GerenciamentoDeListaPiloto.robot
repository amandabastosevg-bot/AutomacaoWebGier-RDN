*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${botaoAbrir}        cphContent_btnAbrir


*** Keywords ***
Em Gerenciamento de Lista Piloto, em Etapa/Modalidade selecionar "${etapaModaliodade}"
    Selecionar a option "${etapaModaliodade}" no select/dropdown "cphContent_ddlModalidadeEnsino"
    Aguardar tela de carregamento

Em Gerenciamento de Lista Piloto, em Agrupamento/Curso, selecionar "${agrupamento}"
    Selecionar a option "${agrupamento}" no select/dropdown "cphContent_ddlAgrupamentoCurso"
    Aguardar tela de carregamento

Em Gerenciamento de Lista Piloto, em Ciclo, selecionar "${ciclo}"
    Selecionar a option "${ciclo}" no select/dropdown "cphContent_ddlCiclo"
    Aguardar tela de carregamento

Em Gerenciamento de Lista Piloto, em Escola, selecionar "${escola}"
    Selecionar a option "${escola}" no select/dropdown "cphContent_ddlEscola"
    Aguardar tela de carregamento

Em Gerencimento de Lista Piloto, clicar em Abrir Listas
    Clicar no campo com id "${botaoAbrir}"
    Aguardar tela de carregamento