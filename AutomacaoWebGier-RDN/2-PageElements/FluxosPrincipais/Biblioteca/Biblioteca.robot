*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoTipoBiblioteca}                cphContent_ddlTipoBiblioteca
${campoDescricaoBiblioteca}           cphContent_txtNomeBiblioteca
${campoAcervo}                        cphContent_ddlAcervoPublico

*** Keywords ***
Em Biblioteca, em Tipo de Estabelecimento, selecionar "${tipoEstabelecimento}"
    Selecionar a option "${tipoEstabelecimento}" no select/dropdown "cphContent_ddlTipoEstabelecimento"
    Aguardar tela de carregamento

Em Biblioteca, em Tipo de Biblioteca, selecionar "${tipoBiblioteca}"
    Selecionar a option "${tipoBiblioteca}" no select/dropdown "${campoTipoBiblioteca}"
    Aguardar tela de carregamento

Em Biblioteca, em Nome da Biblioteca, digitar "${nome}"
    Input Text    ${campoDescricaoBiblioteca}    ${nome}
    Sleep    1

Em Biblioteca, em Acervo Público, selecionar "${acervo}"
    Selecionar a option "${acervo}" no select/dropdown "${campoAcervo}"
    Sleep    1
    
Em Biblioteca, em Horário de abertura, digitar "${horario}"
    Input Text    cphContent_txtAbertura    ${horario}
    Sleep    1

Em Biblioteca, em Horário de fechamento, digitar "${horario}"
    Input Text    cphContent_txtFechamento    ${horario}
    Sleep    1

Em Biblioteca, em Dias de funcionamento, selecionar "Segunda-feira, Terça-feira, Quarta-feira, Quinta-feira e Sexta-feira"
    Clicar no campo com id "checkDiaSemana_0"
    Clicar no campo com id "checkDiaSemana_1"
    Clicar no campo com id "checkDiaSemana_2"
    Clicar no campo com id "checkDiaSemana_3"
    Clicar no campo com id "checkDiaSemana_4"
    Sleep    1

Em Biblioteca, em Correio eletrônico, digitar "${email}"
    Input Text    cphContent_txtEmail    ${email}
    Sleep    3

Em Biblioteca, em Tipo de Telefone, selecionar "${tipoTelefone}"
    Selecionar a option "${tipoTelefone}" no select/dropdown "cphContent_ddlTipoTel"    
    Aguardar tela de carregamento
    Sleep    1

Em Biblioteca, em DDD, digitar "${ddd}"
    Input Text    cphContent_txtDdd    ${ddd}
    Sleep    1
    
Em Biblioteca, em Telefone, digitar "${telefone}"
    Input Text    cphContent_txtTelefone    ${telefone}
    Sleep    1

Clicar em "Adicionar Número"
    Clicar no campo com id "cphContent_btnAddNumero"
    Aguardar tela de carregamento

Em Biblioteca, em Permite emissão do recibo de empréstimo e devolução, selecionar "SIM"
    Clicar no campo com id "cphContent_rbPermiteEmissaoRecibo_0"
    Sleep    1

 Em Biblioteca, em Correio eletrônico, clicar em Incluir
    Clicar no campo com id "cphContent_btnIncluirEmail"
    Aguardar tela de carregamento    
    Sleep    2