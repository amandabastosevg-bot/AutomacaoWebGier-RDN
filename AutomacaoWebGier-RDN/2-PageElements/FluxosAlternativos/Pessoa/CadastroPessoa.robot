*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary    locale=pt-BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoNomePessoa}                      cphContent_ucDadosPessoais_txtNomeCompleto
${campoDataNascimento}                  txtDNasc      
${campoSexoPessoa}                      cphContent_ucDadosPessoais_ddlSexo
${campoNacionalidade}                   cphContent_ucDadosPessoais_ddlNacionalidade
${campoUFNascimento}                    cphContent_ucDadosPessoais_ddlUfNascimento
${campoCidade}                          cphContent_ucDadosPessoais_ddlCidadeNasc
${campoCorRaca}                         cphContent_ucDadosSociais_ddlCorPele
${campoCEP}                             txtCep
${campoNumeroCEP}                       cphContent_ucEnderecos_txtNumero
${campoZona}                            cphContent_ucEnderecos_ddlZona
${campoEmail}                           cphContent_ucDadosPessoais_txtEmail
${botaoIncluirResidencial}              cphContent_ucEnderecos_btnIncluirResidencial
${botaoSalvarPessoa}                    cphContent_btnCadastrarPessoa
${naoPossuiEmail}               cphContent_ucDadosPessoais_chkNaoPossuiEmail
${campoNomeCadastroPessoa}                    cphContent_ucDadosPessoais_txtNomeCompleto    
${campoNacionalidadePessoa}     cphContent_ucDadosPessoais_ddlNacionalidade
${campoRG}                      cphContent_ucDocumentos_txtRg
${campoRGDigito}                cphContent_ucDocumentos_txtRgDigito
${campoOrgaoEmissor}            cphContent_ucDocumentos_ddlOrgaoEmissor
${campoDataExpedicao}           cphContent_ucDocumentos_txtRgDExpedicao
${campoNumeroCEP}               cphContent_ucEnderecos_txtNumero
${botaoIncluir}                 cphContent_ucEnderecos_btnIncluirResidencial
${botaoCadastroPessoaSim}       cphContent_Mensagem_Padrao_btnSim
${botaoCadastroPessoaNao}       cphContent_Mensagem_Padrao_btnNao
${botaoAcoesPessoa}               //input[@name='ctl00$cphContent$dtlConsultaPessoa$ctl00$A2'][contains(@id,'0')]
${botaoVisualizarPessoa}          cphContent_dtlConsultaPessoa_lkbVisualizar_0
${campoLocalizacaoDifereciada}    cphContent_ucEnderecos_ddlLocalizacaoDiferenciadaResidencial
${CorreioEletronico}              cphContent_ucDadosPessoais_txtEmail

*** Keywords ***
Selecionar o botão 'Cadastrar'
    Execute JavaScript  document.getElementById("cphContent_btnCad").click();
    Wait Until Element Is Visible    ${campoNomePessoa}    

Clicar no campo 'Nome' e digitar o valor "${nomePessoa}"
    ${codPessoaRandom}   Random Number   6
    Execute JavaScript  document.getElementById("${campoNomePessoa}").click();
    Input Text    ${campoNomePessoa}    ${nomePessoa}${codPessoaRandom}

Clicar no campo 'Sexo' e selecionar a opção "${Sexo}"
    Run Keyword If    '${Sexo}' == 'FEMININO'  Execute JavaScript   $('#${campoSexoPessoa}').val("1").trigger('chosen:updated');
    Run Keyword If    '${Sexo}' == 'MASCULINO'  Execute JavaScript   $('#${campoSexoPessoa}').val("2").trigger('chosen:updated');
    Run Keyword If    '${Sexo}' == 'NÃO INFORMADO'  Execute JavaScript   $('#${campoSexoPessoa}').val("3").trigger('chosen:updated');
    Sleep  5

Clicar no campo 'Data de Nascimento' e digitar o valor "${Data}"
    Input Text   ${campoDataNascimento}    ${Data}
    Fechar o modal de calendário

Clicar no campo 'CPF do Responsável*' e digitar o valor "${CPF}"
    Execute JavaScript  document.getElementById("${campoCPFresponsavel}").click();
    Input Text       ${campoCPFresponsavel}    ${CPF}
    Sleep  5

Clicar no Campo 'Correio Eletrônico' e digitar o Valor "${Email}"
    Execute JavaScript  document.getElementById("${campoEmail}").click();
    Input Text       ${campoEmail}    ${Email}
    Sleep  5

Clicar no botão 'Incluir'
    Execute JavaScript  document.getElementById("${botaoIncluirResidencial}").click();
    Aguardar tela de carregamento

Clicar no 'Botão Salvar'
    Execute JavaScript  document.getElementById("${botaoSalvarPessoa}").click();
    Aguardar tela de carregamento

Visualizar a mensagem: CORREIO ELETRÔNICO INVÁLIDO
    Wait Until Element Is Visible    locator=cphContent_Mensagem_Padrao_lblMsg  

Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: DATA DE NASCIMENTO    
    Wait Until Page Contains Element    //div[@class='msg left'][contains(.,'Os campos a seguir são de preenchimento obrigatório:Dados Pessoais: Data de Nascimento')]    

Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: NOME
    Wait Until Page Contains Element    //div[@class='divConteudo'][contains(.,'Os campos a seguir são de preenchimento obrigatório:Dados Pessoais: Nome')]

Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: SEXO 
    Wait Until Page Contains Element    //div[@class='divConteudo'][contains(.,'Os campos a seguir são de preenchimento obrigatório:Dados Pessoais: Sexo')]    

Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: NACIONALIDADE  
    Wait Until Page Contains Element    //div[@class='msg left'][contains(.,'Os campos a seguir são de preenchimento obrigatório:Dados Pessoais: Nacionalidade')]

Em Cadastro de Pessoa, no campo CPF, inserir um CPF válido
    ${CPFPessoa}    FakerLibrary.cpf
    Set Suite Variable    ${CPFPessoa}
    Set Suite Variable    ${cpfFakeAluno}    ${CPFPessoa}
    Input Text  ${campoCPF}  ${CPFPessoa}

Clicar no botão Incluir
    Wait Until Element Is Visible    ${botaoIncluir}
    Execute JavaScript  document.getElementById("${botaoIncluir}").click();
    Aguardar tela de carregamento

No modal Deseja Cadastrar Outra Pessoa?, clicar em "${cadastroSimNao}"
    Run Keyword If    '${cadastroSimNao}' == 'Sim'  Execute JavaScript  document.getElementById("${botaoCadastroPessoaSim}").click();
    Run Keyword If    '${cadastroSimNao}' == 'Não'  Execute JavaScript  document.getElementById("${botaoCadastroPessoaNao}").click();

Em Cadastro de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Execute JavaScript   $(cphContent_ddlTipoPesquisa').val("2").trigger('chosen:updated');
    Execute JavaScript   $('cphContent_ddlTipoPesquisa').trigger('change');
    Aguardar tela de carregamento

Em Cadastro de Pessoa, clicar no botão Salvar
    Wait Until Element Is Visible    cphContent_btnCadastrarPessoa
    Execute JavaScript  document.getElementById("cphContent_btnCadastrarPessoa").click();
    Aguardar tela de carregamento

Em Consulta de Pessoa, em Tipo de Pesquisa, inserir o CPF cadastrado
    Input Text    cphContent_txtCpf    ${CPFPessoa} 

Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar CPF
    Execute JavaScript   $('#cphContent_ddlTipoPesquisa').val("1").trigger('chosen:updated');
    Execute JavaScript   $('#cphContent_ddlTipoPesquisa').trigger('change');
    Aguardar tela de carregamento
    Execute JavaScript   $('#cphContent_ddlTipoPesquisa').val("2").trigger('chosen:updated');
    Execute JavaScript   $('#cphContent_ddlTipoPesquisa').trigger('change');
    Aguardar tela de carregamento

Em Consulta de Pessoa, clicar em Pesquisar
    Execute JavaScript  document.getElementById("cphContent_btnPesquisa").click();
    Aguardar tela de carregamento

Em Visualizar Pessoa, clicar em Voltar
    Execute JavaScript  document.getElementById("cphContent_btnConsu").click();
    Aguardar tela de carregamento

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

Em Consulta de Pessoa, verificar se o botão Desativar está inativo
    Element Attribute Value Should Be    cphContent_dtlConsultaPessoa_lkbExcluir_0    class    aspNetDisabled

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

Em Cadastro de Pessoa, em Matrícula Certidão, inserir uma certidão válida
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

Em Cadastro de Pessoa, clicar em Salvar
    Wait Until Element Is Visible    cphContent_btnCadastrarPessoa
    Execute JavaScript  document.getElementById("cphContent_btnCadastrarPessoa").click(); 
    Aguardar tela de carregamento
