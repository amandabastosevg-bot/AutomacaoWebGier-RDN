*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${cor}    cphContent_ddlCor

*** Keywords ***

Em Tipo de Atividade, verificar se é exibido o alerta "Informe a Descrição."
    Wait Until Element Is Visible    cphContent_Mensagem_Padrao_lblMsg
    Sleep    2

Em Tipo de Atividade, no campo Descrição, informar NEGATIVO AUTOMACAO
    Input Text    cphContent_txtDescricao    NEGATIVO AUTOMACAO

Em Tipo de Atividade, verificar se é exibido o alerta "Informe uma Cor."  
    Wait Until Element Is Visible    cphContent_Mensagem_Padrao_lblMsg
    Sleep    2

Em Tipo de Atividade, selecionar a opção "${SelecaoCor}"
    Selecionar a option "${SelecaoCor}" no select/dropdown "${cor}"
    Aguardar tela de carregamento
    Sleep    2

Em Tipo de Atividade, verificar se é exibido o alerta "Informe as Modalidades e Tipos de Estabelecimento."
    Wait Until Element Is Visible    cphContent_Mensagem_Padrao_lblMsg
    Sleep    2

Em Tipo de Atividade, selecionar a informação: "Atividade Complementar"    
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_1"
    Aguardar tela de carregamento

Em Tipo de Atividade, no campo Quantidade Mínima, informar "20"  
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_1    20
