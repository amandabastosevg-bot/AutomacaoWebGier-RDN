*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoNomeCadastroPessoa}      cphContent_ucDadosPessoais_txtNomeCompleto
${campoDataNascimento}          txtDNasc      
${naoPossuiEmail}               cphContent_ucDadosPessoais_chkNaoPossuiEmail
${campoSexoPessoa}              cphContent_ucDadosPessoais_ddlSexo
${campoNacionalidadePessoa}     cphContent_ucDadosPessoais_ddlNacionalidade
${campoUFNascimento}            cphContent_ucDadosPessoais_ddlUfNascimento
${campoCidade}                  cphContent_ucDadosPessoais_ddlCidadeNasc
${campoRG}                      cphContent_ucDocumentos_txtRg
${campoRGDigito}                cphContent_ucDocumentos_txtRgDigito
${campoOrgaoEmissor}            cphContent_ucDocumentos_ddlOrgaoEmissor
${campoDataExpedicao}           cphContent_ucDocumentos_txtRgDExpedicao
${campoCorRaca}                 cphContent_ucDadosSociais_ddlCorPele
${campoCEP}                     txtCep
${campoNumeroCEP}               cphContent_ucEnderecos_txtNumero
${campoZona}                    cphContent_ucEnderecos_ddlZona
${botaoIncluir}                 cphContent_ucEnderecos_btnIncluirResidencial
${botaoAcoesPessoa}             //input[@name='ctl00$cphContent$dtlConsultaPessoa$ctl00$A2'][contains(@id,'0')]
${botaoVisualizarPessoa}        cphContent_dtlConsultaPessoa_lkbVisualizar_0


*** Keywords ***
Em Cadastro de Pessoa, no campo Nome, inserir o nome "${nomePessoa}"
    Set Suite Variable    ${campoNomeCadastroPessoa} 
    ${codPessoaRandom}   Random Number   6    True
    Input Text    ${campoNomeCadastroPessoa}    ${nomePessoa}${codPessoaRandom}

Em Cadastro de Pessoa, no campo Nome, para o Professor inserir o nome "${nomePessoaProfessor}"
    Input Text    ${campoNomeCadastroPessoa}    ${nomePessoaProfessor}

Em Cadastro de Pessoa, no campo Sexo, selecionar "${sexo}"
    Selecionar a option "${sexo}" no select/dropdown "cphContent_ucDadosPessoais_ddlSexo"
    
Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "${dataNascimento}"
    Set Suite Variable    ${dataNascimento}
    Input Text   ${campoDataNascimento}    ${dataNascimento}
    Fechar o modal de calendário

Clicar no checkbox Pessoa não possui correio eletrônico
    Execute JavaScript  document.getElementById("${naoPossuiEmail}").click();
    Aguardar tela de carregamento

Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "${nacionalidade}"
    Selecionar a option "${nacionalidade}" no select/dropdown "cphContent_ucDadosPessoais_ddlNacionalidade"

Em Cadastro de Pessoa, no campo País Origem, selecionar "${paisOrigem}"
    Execute JavaScript   $("#cphContent_ucDadosPessoais_ddlPaisOrigem").val($('option:contains("${paisOrigem}")').val()).trigger('chosen:updated');
    Execute JavaScript   $('#cphContent_ucDadosPessoais_ddlPaisOrigem').trigger('change');

Em Cadastro de Pessoa, no campo RNE, inserir um RNE válido
    ${numeroRNE}    Random Number   6    True
    Set Suite Variable    ${RNE}    V${numeroRNE}-S
    Set Suite Variable    ${RNEAluno}    ${RNE}
    Input Text    cphContent_ucDocumentos_txtRg    ${RNE}

Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "${UF}"
    Selecionar a option "${UF}" no select/dropdown "cphContent_ucDadosPessoais_ddlUfNascimento"

Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "${cidade}"
    Selecionar a option "${cidade}" no select/dropdown "cphContent_ucDadosPessoais_ddlCidadeNasc"
Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    ${RG}   Random Number   10    True
    Input Text  ${campoRG}  ${RG}

Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    ${digitoRG}   Random Number    1
    Input Text    ${campoRGDigito}    ${digitoRG}    

Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "${orgaoEmissor}"
    Run Keyword If    '${orgaoEmissor}' == 'SSP'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("31").trigger('chosen:updated');

Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "${data}"
    Input Text   ${campoDataExpedicao}    ${data}

Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "${corRaca}"
    Selecionar a option "${corRaca}" no select/dropdown "cphContent_ucDadosSociais_ddlCorPele"

Em Cadastro de Pessoa, no campo CEP, inserir o CEP "${CEP}"
    Wait Until Element Is Visible    ${campoCEP}
    Input Text   ${campoCEP}    ${CEP}

Em Cadastro de Pessoa, no campo Número, inserir o número "${numeroCEP}"
    Input Text   ${campoNumeroCEP}    ${numeroCEP}
    Sleep    2
    Aguardar tela de carregamento
    Input Text   ${campoNumeroCEP}    ${numeroCEP}

Em Cadastro de Pessoa, no campo Zona, selecionar "${zona}"
    Selecionar a option "${zona}" no select/dropdown "cphContent_ucEnderecos_ddlZona"
    Aguardar tela de carregamento


Em Cadastro de Pessoa, no campo Localização difereciada, clicar em "${LocalizacaoDifereciada}"
    Selecionar a option "${LocalizacaoDifereciada}" no select/dropdown "cphContent_ucEnderecos_ddlLocalizacaoDiferenciadaResidencial"
    Aguardar tela de carregamento

Clicar no botão Incluir
    Execute JavaScript  document.getElementById("${botaoIncluir}").click();
    Aguardar tela de carregamento

 
Em Cadastro de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Execute JavaScript   $(cphContent_ddlTipoPesquisa').val("2").trigger('chosen:updated');
    Execute JavaScript   $('cphContent_ddlTipoPesquisa').trigger('change');
    Aguardar tela de carregamento

Em Consulta de Pessoa, em Tipo de Pesquisa, inserir o CPF cadastrado
    Input Text    cphContent_txtCpf    ${CPFPessoa} 

Verificar se no grid é exibido o nome "${nome}"
    Wait Until Page Contains    ${nome}

Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "${TipoPesquisa}"
    Selecionar a option "${TipoPesquisa}" no select/dropdown "cphContent_ddlTipoPesquisa"

Em Consulta de Pessoa, inserir o CPF cadastrado
    Aguardar tela de carregamento
    Input Text    cphContent_txtCpf    ${CPFPessoa}

Em Consulta de Pessoa, clicar em Pesquisar
    Execute JavaScript  document.getElementById("cphContent_btnPesquisa").click();
    Aguardar tela de carregamento

Em Visualizar Pessoa, clicar em Voltar
    Execute JavaScript  document.getElementById("cphContent_btnConsu").click();
    Aguardar tela de carregamento

Em Editar Pessoa, no campo Nome, inserir o nome "${nome}"
    Clear Element Text    ${campoNomeCadastroPessoa}
    Input Text   ${campoNomeCadastroPessoa}    ${nome}

Em Editar Pessoa, no campo Data de Nascimento, inserir a data "${data}"
    Clear Element Text    ${campoDataNascimento}
    Input Text   ${campoDataNascimento}    ${data}
    Fechar o modal de calendário

Em consulta, no campo Nome, inserir o nome "${nome}"
    Set Suite Variable  ${campoNome}    cphContent_txtNome
    Input Text    ${campoNome}    ${nome}

Em consulta, no campo D. Nascimento, inserir a data "${dataNascimento}"
    Set Suite Variable  ${campoDataNascimento}            cphContent_txtDNasc
    Input Text    ${campoDataNascimento}    ${dataNascimento}
    Set Suite Variable    ${botaoPesquisar}    cphContent_btnPesquisa

Verificar se no grid é exibido o CPF "${CPF}"
    Wait Until Page Contains  ${CPF}    10

Verificar se no grid é exibido o RG "${RG}"
    Wait Until Page Contains  ${RG}    10

Verificar se no grid é exibido a Data de Nascimento "${dataNascimento}"
    Wait Until Page Contains  ${dataNascimento}    10

Clicar no botão "Ações"
    Execute JavaScript  xPathResult = document.evaluate("${botaoAcoesPessoa}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
    Execute JavaScript  xPathResult.singleNodeValue.click() 

Clicar no botão "Editar"
    Execute JavaScript  document.getElementById("cphContent_dtlConsultaPessoa_lkbEditar_0").click();
    Aguardar tela de carregamento

Clicar no botão "Desativar"
    Execute JavaScript  document.getElementById("cphContent_dtlConsultaPessoa_lblAtivoDesativo_0").click();
    Aguardar tela de carregamento

Clicar no botão "Visualizar"
    Execute JavaScript  document.getElementById("${botaoVisualizarPessoa}").click();

Verificar se é exibido o nome "${nome}"
    Set Suite Variable      ${campoNome}      ctl00$cphContent$ucDadosPessoais$txtNomeCompleto
    Element Attribute Value Should Be     ${campoNome}  value   ${nome}

Verificar se é exibido a data de nascimento "${dataNascimento}"
    Set Suite Variable      ${campoNascimento}      ctl00$cphContent$ucDadosPessoais$txtDNasc
    Element Attribute Value Should Be     ${campoNascimento}  value   ${dataNascimento}


Clicar em OK no Modal de Desativado com Sucesso
    Wait Until Page Contains Element   cphContent_MensagemPadrao_btnOk
    Execute JavaScript  document.getElementById("cphContent_MensagemPadrao_btnOk").click();

Em Consulta de Pessoa, verificar se o botão ativar esta habilitado
    Wait Until Page Contains    Ativar     

Em Cadastro de Pessoa, no campo Nome, inserir o nome cadastrado
    Clear Element Text    cphContent_ucDadosPessoais_txtNomeCompleto
    Input Text   cphContent_ucDadosPessoais_txtNomeCompleto    ${nomeCompletoResponsavel}

Em Cadastro de Pessoa, no campo Nome, inserir um nome aleatório
    ${nomeCompletoAluno}    Name Male
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    ã    a
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    á    a
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    ê    e
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    é    e
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    í    i
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    ó    o
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    ô    o
    ${nomeCompletoAluno}    Replace String    ${nomeCompletoAluno}    ç    c
    ${nomeCompletoAluno}    Fetch From Right    ${nomeCompletoAluno}    .
    ${nomeCompletoAluno}    Strip String	    ${nomeCompletoAluno}    both
    Set Suite Variable    ${nomeCompletoAluno}
    Input Text    ${campoNomeCadastroPessoa}    ${nomeCompletoAluno}

Em Cadastro de Pessoa, em Certidão de Nascimento, clicar em Nova Certidão de Nascimento
    Execute JavaScript  document.getElementById("cphContent_ucDocumentos_chkNovaCertidaoNascimento").click();
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Matrícula Certidão, inserir um certidão válida
    Gerar Certidão de Nascimento Aleatório
    Input Text    cphContent_ucDocumentos_txtCertidaoNascimentoMatricula    ${certidaoAleatoria}

Em Cadastro de Pessoa, em Certidão, em Data de Emissão, inserir "${dataEmissaoCertidao}"
    Input Text    cphContent_ucDocumentos_txtCertidaoNascimentoEmissao    ${dataEmissaoCertidao}

Em Cadastro de Pessoa, em Vínculos de Parentesco, inserir o Nome "${nomeParentesco}"
    Input Text    cphContent_ucVinculos_PesquisarPessoaParente_txtNome    ${nomeParentesco}

Em Cadastro de Pessoa, em Vínculos de Parentesco, inserir a Data de Nascimento "${nascimentoParentesco}"
    Input Text    cphContent_ucVinculos_PesquisarPessoaParente_txtDNasc    ${nascimentoParentesco}
    
Em Cadastro de Pessoa, em Vínculos de Parentesco, clicar em Pesquisar
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_PesquisarPessoaParente_btnPesquisa").click();
    Aguardar tela de carregamento

Em Cadastro Rapido de Pessoa, clicar em Sim no Modal
    Wait Until Element Is Visible    cphContent_ucVinculos_PesquisarPessoaParente_MensagemPadrao_btnSim
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_PesquisarPessoaParente_MensagemPadrao_btnSim").click();
    Aguardar tela de carregamento

Em Cadastro Rapido de Pessoa, em Nome, inserir um nome aleatório
    Wait Until Element Is Visible    cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_btnSalvar
    ${nomeCompletoResponsavel}    Name Female
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    ã    a
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    á    a
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    ê    e
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    é    e
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    í    i
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    ó    o
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    ô    o
    ${nomeCompletoResponsavel}    Replace String    ${nomeCompletoResponsavel}    ç    c
    ${nomeCompletoResponsavel}    Fetch From Right    ${nomeCompletoResponsavel}    .
    ${nomeCompletoResponsavel}    Strip String	    ${nomeCompletoResponsavel}    both
    Set Suite Variable    ${nomeCompletoResponsavel}
    Input Text    ctl00$cphContent$ucVinculos$PesquisarPessoaParente$CadastroRapidoPessoa$txtNome    ${nomeCompletoResponsavel}

Em Cadastro Rapido de Pessoa, em Data de Nascimento, inserir "${nascimentoCadastroRapido}"
    Input Text    cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_txtDataNascimento    ${nascimentoCadastroRapido}

Em Cadastro Rapido de Pessoa, em Sexo, selecionar "${sexoCadastroRapido}"
    Execute JavaScript   $("#cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_ddlSexo").val($('option:contains("${sexoCadastroRapido}")').val()).trigger('chosen:updated');
    Execute JavaScript   $('#cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_ddlSexo').trigger('change');
    Aguardar tela de carregamento

Em Cadastro Rapido de Pessoa, em CPF, inserir um CPF válido
    ${cpfFakeResponsavel}    FakerLibrary.cpf
    Set Suite Variable    ${cpfFakeResponsavel}
    Input Text    cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_txtCpf    ${cpfFakeResponsavel}

Em Cadastro Rapido de Pessoa, clicar em Salvar
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_btnSalvar").click();
    Aguardar tela de carregamento

Em Cadastro Rapido de Pessoa, clicar em OK no Modal
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_MensagemPadrao_btnOk").click();
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Grau de Parentesco, selecionar "${grauParentesco}"
    Wait Until Element Is Visible    cphContent_ucVinculos_btnInserirParente
    Execute JavaScript   $("#cphContent_ucVinculos_ddlGrauParentesco").val($('option:contains("${grauParentesco}")').val()).trigger('chosen:updated');
    Execute JavaScript   $('#cphContent_ucVinculos_ddlGrauParentesco').trigger('change');
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Responsável Legal
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_chkResponsavelLegal").click();
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Responsável Principal
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_chkResponsavelPrincipal").click();
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Inserir Parente
    Execute JavaScript  document.getElementById("cphContent_ucVinculos_btnInserirParente").click();
    Aguardar tela de carregamento

Em consulta de Pessoa, em situação, selecionar "${situacao}"
    Selecionar a option "${situacao}" no select/dropdown "cphContent_ddlUsuarioAtivo"
    Aguardar tela de carregamento

Em Cadastro de Pessoa, no campo Possui Defifiência?, selecionar "Sim"
    Clicar no campo com id "cphContent_ucDadosSociais_radioDeficiencia_1"
    Aguardar tela de carregamento

Em Cadastro de Pessoa, no campo Selecionar a Deficiência, selecionar "${deficiencia}"
    Selecionar a option "${deficiencia}" no select/dropdown "cphContent_ucDadosSociais_lbSelecionarDeficiencia"
    Aguardar tela de carregamento

Em Cadastro de Pessoa, no campo Anexar Laudo, selecionar o arquivo 
    Choose File   cphContent_ucDadosSociais_fileupLaudoAnexo    ${path}\\teste-banner.jpg
    Aguardar tela de carregamento

Em Cadastro de Pessoa, no campo Anexar Laudo, clicar em Inserir    
    Clicar no campo com id "cphContent_ucDadosSociais_btnLaudoAnexo"
    Aguardar tela de carregamento

Em Cadastro de Pessoa, em Contatos, em tipo, selecionar "${tipoContato}"
    Selecionar a option "${tipoContato}" no select/dropdown "cphContent_ucContato_ddlTipoTel"
    Aguardar tela de carregamento
    Sleep    1

Em Cadastro de Pessoa, em DDD, inserir "${ddd}"
    Input Text    cphContent_ucContato_txtDdd    ${ddd}
    Sleep    1

Em Cadastro de Pessoa, em Telefone, campo Zona, inserir "${telefone}"
    Input Text    cphContent_ucContato_txtTelefone    ${telefone}
    Sleep    1

Clicar em Adicionar Numero    
    Clicar no campo com id "cphContent_ucContato_btnAddNumero"
    Aguardar tela de carregamento
    