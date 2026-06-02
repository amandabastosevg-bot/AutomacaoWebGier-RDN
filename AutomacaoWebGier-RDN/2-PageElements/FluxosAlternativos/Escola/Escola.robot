*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoTipoEstabelecimento}    cphContent_ddlTipoEstabelecimento            
${campoEsfera}                 cphContent_ddlEsfera
${botaoIncluirEmail}           cphContent_btnIncluirEmail 
${botaoAdicionarNumero}        cphContent_btnAddNumero
${campoTipoTelefone}           cphContent_ddlTipoTel 
${campoTipoRedeSocial}         cphContent_ddlRSTipo  
${botaoMaisAdicionar}          cphContent_btnRSAdicionar   
${campoRegiaoGeografica}       cphContent_ddlRegiaoGeografica 
${checkSemCep}                 cphContent_chkSemCep
    
*** Keywords ***

Clicar em Não possui CEP   
    Clicar no campo com id "${checkSemCep}"
    Aguardar tela de carregamento

Em Escola, em Tipo de Estabelecimento, selecionar "${tipoEstabelecimento}"
    Selecionar a option "${tipoEstabelecimento}" no select/dropdown "${campoTipoEstabelecimento}"
    Aguardar tela de carregamento

Em Escola, em Esfera, selecionar "${esfera}"
    Selecionar a option "${esfera}" no select/dropdown "${campoEsfera}"
    Aguardar tela de carregamento

Em Escola, em Razão Social, inserir "${razaoSocial}"
    Input Text    cphContent_txtRazaoSocial    ${razaoSocial}
    Sleep    2

Em Escola, em Nome da Escola, inserir "${nomeEscola}"
    Input Text    cphContent_txtNomeEstrutura    ${nomeEscola}
    Sleep    2
Em Escola, em Sigla, inserir "${sigla}"
    Input Text    cphContent_txtSigla    ${sigla}
    Sleep    2

Em Escola, clicar em Incluir correio eletrônico
    Clicar no campo com id "${botaoIncluirEmail}"
    Aguardar tela de carregamento
    
Em Escola, em Correio Eletônico, inserir "${email}"
    Input Text    cphContent_txtEmail    ${email}
    Sleep    2

Em Escola, clicar em Adicionar Número
    Clicar no campo com id "${botaoAdicionarNumero}"
    Aguardar tela de carregamento

Em Escola, em Tipo do Telefone, selecionar "${tipoTelefone}"
    Selecionar a option "${tipoTelefone}" no select/dropdown "${campoTipoTelefone}"
    Aguardar tela de carregamento

Em Escola, em DDD, inseirir "${ddd}"
    Input Text    cphContent_txtDdd    ${ddd}
    Sleep    2

Em Escola, em Telefone, inserir "${telefone}"
    Input Text    cphContent_txtTelefone    ${telefone}
    Sleep    2

Em Escola, em Tipo de Rede Social, selecionar "${tipoRedeSocial}"
    Selecionar a option "${tipoRedeSocial}" no select/dropdown "${campoTipoRedeSocial}"
    Aguardar tela de carregamento

Em Escola, clicar em Adiconar Redes Sociais 
    Clicar no campo com id "${botaoMaisAdicionar}"
    Aguardar tela de carregamento

Em Escola, em Link da Rede Social, inserir "${redeSocial}"
    Input Text    cphContent_txtRSLink    ${redeSocial}
    Sleep    2

Em Escola, em Região Geográfica, selecionar "${regiaoGeografica}"
    Selecionar a option "${regiaoGeografica}" no select/dropdown "${campoRegiaoGeografica}"
    Aguardar tela de carregamento
    
Em Escola, em campo CEP, inserir o CEP 
    Input Text   cphContent_txtCep    18035‑380
    Clicar no campo com id "cphContent_txtEndereco"
    Sleep    3

 Em Escola, em campo Número, inserir o número 
    Input Password    txtEndNumero    13
    Sleep    2

