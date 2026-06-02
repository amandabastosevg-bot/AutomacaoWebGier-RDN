*** Settings ***
Library    SeleniumLibrary
Library    FakerLibrary    locale=pt-BR
Library    RequestsLibrary
Library    DateTime

*** Variable ***
### Alterar variável path para o caminho da pasta em sua máquina antes dos testes
### Deixar somente o seu path sem comentário 


@{botoesCadastrar}                  cphContent_btnCad    cphContent_btnCadastrar    cphContent_btnCadastroConfiguracao
@{botoesIncluir}                    cphContent_ucEnderecos_btnIncluirResidencial    cphContent_btnIncluir    cphContent_btnIncluiResponsavel  
@{botoesAdicionar}                  cphContent_btnAdd    cphContent_btnAdicionar    
@{botoesSalvar}                     cphContent_btnCadastrarPessoa    cphContent_btnSalvar    cphContent_Justificativa_btnSalvar    cphContent_EstruturaAdicionar1_btnSalvar    cphContent_PessoaResponsavel_CadastroRapidoPessoa_btnSalvar
@{botoesOkModal}                    cphContent_Mensagem_Padrao_btnOk    cphContent_MensagemPadrao_btnOk    cphContent_Justificativa_Mensagem_Padrao_Outer_btnOk     cphContent_ucVinculos_PesquisarPessoaParente_CadastroRapidoPessoa_MensagemPadrao_btnOk    cphContent_Mensagem_Grande_btnOk    cphContent_EstruturaAdicionar1_Mensagem_Padrao_btnOk    cphContent_PesquisaPessoa_MensagemPadrao_btnOk    cphContent_PessoaResponsavel_CadastroRapidoPessoa_MensagemPadrao_btnOk    cphContent_PesquisarPessoa_MensagemPadrao_btnOk
@{botoesPesquisar}                  cphContent_btnPesquisar    cphContent_btnPesquisa     cphContent_btnBusca    cphContent_PesquisaPessoa_btnPesquisa    cphContent_PesquisarPessoa_btnPesquisa    cphContent_BuscaEscola_btnPesquisa  
@{botoesVoltar}                     cphContent_btnVoltar    cphContent_btnConsu
@{botoesSimModal}                   cphContent_Mensagem_Padrao_btnSim    cphContent_MensagemPadrao_btnSim    cphContent_Justificativa_Mensagem_Padrao_btnSim    cphContent_PesquisaPessoa_MensagemPadrao_btnSim    cphContent_PessoaResponsavel_MensagemPadrao_btnSim
@{botoesNaoModal}                   cphContent_Mensagem_Padrao_btnNao    cphContent_MensagemPadrao_btnNao
@{botoesInserir}                    cphContent_btnInserir    cphContent_btAdicionarCodigo  
@{botoesFechar}                     cphContent_btFechar    cphContent_CadastroRegistroAulaDinamico_btnFechar    cphContent_btnFechar

${path}                          C:\\Users\\amanda.diniz\\Desktop\\RobotFramework\\AutomacaoWebGier-GRU\\4-Arquivos
${campoAnoLetivo}                   cphContent_ddlAnoLetivo
${botaoEditar}                      cphContent_btnEditar
${botaoCancelar}                    cphContent_btnCancelar
${botaoFinalizar}                   cphContent_btnFinalizar
${botaoVincular}                    cphContent_btnVincular
${botaoDataHoje}                    //button[@type='button'][contains(.,'Hoje')]
${campoObservacaoAta}               cphContent_txtObservacaoAtaConcelho
${botaoSalvarAlteracoes}            cphContent_btnSalvarAlteracoes
${AnoLetivo}                        ddlAnoLetivo
${campoNome}                        cphContent_txtNome
${campoNomeEducando}                cphContent_txtNomeAluno
${campoSexo}                        cphContent_ddlSexo
${campoIdentidade}                  cphContent_txtIdentidade
${campoOrgaoEmissor}                cphContent_ddlOrgaoEmissor
${campoDataDeNascimento}            cphContent_txtDataNascimento
${trocarPerfilUsuario}              cphHeader_Menu_lblTrocarPerfil
&{body}                             acao=gerador_certidao       pontuacao=N     tipo_certidao=nascimento
${campoPesquisaEstrutura}           //input[contains(@class,'textBuscaEstrutura')]
${primeiroResultadoEstrutura}       //html[1]/body[1]/form[1]/div[3]/div[1]/div[1]/div[3]/div[1]/div[2]/div[2]/table[1]/tbody[1]/tr[1]/td[1]
${tituloLogin}                     Label1
${campoLogin}                      txtLogin
${campoSenha}                      txtSenha1
${botaoLogin}                      btnAcessar
${botaoUsuario}                    btnUsuario  
${botaoFinalizar}                  cphContent_btnFinalizar
${botaoLimpar}                     cphContent_btnLimpar 
${botaoImprimir}                   cphContent_btnImprimir
${botaoDataHoje}                   //button[@type='button'][contains(.,'Hoje')]
${campoObservacaoAta}              cphContent_txtObservacaoAtaConcelho
${campoPeriodo}                    cphContent_ddlPeriodo
${campoEtapaModaliodade}           cphContent_ddlTipoEnsino    
${checkBoxTodos}                   (//input[contains(@type,'checkbox')])[1]
${botaoExcluir}                    cphContent_btnExcluir  
${campoCPF}                        cphContent_ucDocumentos_txtCpf
${campoCPFresponsavel}             txtCpfResponsavel  
${botaoAplicar}                    cphContent_btnAplicar
${campoEscola}                     cphContent_ddlEscola 
${campoCEP}                        txtCep
${campoNumeroCEP}                  cphContent_ucEnderecos_txtNumero
${campoCiclo}                      cphContent_ddlCiclo  

*** Keywords ***
Abrir o navegador
    Open Browser    url=https://www.google.com/    browser=chrome
    Maximize Browser Window

Fechar o navegador
    Capture Page Screenshot
    Close Browser

Acessar o ambiente "${url}"
    Go to   ${url}

Aguardar tela de carregamento
    Wait Until Element Is Not Visible    class=carregando    300

Entrar com as credenciais "${login}" e "${senha}" 
    Wait Until Element Is Visible   ${tituloLogin}   timeout=30
    Input Text  ${campoLogin}  ${login}
    Input Text  ${campoSenha}  ${senha}
    Click Button  ${botaoLogin}

Verificar se aparece o texto "${texto}"
    Wait Until Page Contains    ${texto}    20

Pesquisar "${pesquisaEstrutura}" e selecionar o primeiro resultado
    Set Test Variable    ${pesquisaEstrutura}   
    Input Text  ${campoPesquisaEstrutura}    ${pesquisaEstrutura}
    Click Element  ${primeiroResultadoEstrutura}
    
Entrar no módulo "${nomeModulo}"
    ${nomeEixoNaoExiste}    Run Keyword And Return Status    Variable Should Not Exist    ${nomeEixo}
    IF    ${nomeEixoNaoExiste}
        ${nomeEixo}    Set Variable    Operação
        Set Test Variable    ${nomeEixo}
    END

    IF    '${pesquisaEstrutura}' == 'SECRETARIA' and '${nomeEixo}' == 'Operação' and '${nomeModulo}' == 'Gestão'
        Execute JavaScript  xPathResult = document.evaluate("(//span[contains(.,'Gestão')])[2]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()
    ELSE IF   '${pesquisaEstrutura}' == 'SECRETARIA' and '${nomeEixo}' == 'Configuração' and '${nomeModulo}' == 'Gestão'
        Execute JavaScript  xPathResult = document.evaluate("(//span[contains(.,'Gestão')])[2]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()
    ELSE IF   '${pesquisaEstrutura}' == 'SECRETARIA' and '${nomeModulo}' == 'Gestão'
        Execute JavaScript  xPathResult = document.evaluate("(//span[contains(.,'Gestão')])[2]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()
    ELSE IF    '${nomeModulo}' == 'Gestão'
        Execute JavaScript  xPathResult = document.evaluate("(//span[contains(.,'Gestão')])[7]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click() 
    ELSE
        Execute JavaScript  xPathResult = document.evaluate("//span[contains(.,'${nomeModulo}')]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()  
    END

Entrar no eixo "${nomeEixo}"
    Set Test Variable     ${nomeEixo}
        IF   "${nomeEixo}" == "Gestão" or "${nomeEixo}" == "Operação"
            Clicar no campo com Xpath "(//span[contains(.,'${nomeEixo}')])[1]"
        ELSE
            Clicar no campo com Xpath "(//span[contains(.,'${nomeEixo}')])"
    END

Entrar na funcionalidade "${funcionalidade}"
    ${nomeEscolaPortal}    Get Text    cphHeader_lblEstrutura
    Set Test Variable    ${nomeEscolaPortal}
    IF    '${funcionalidade}' == 'Processo de Demandas'
        Execute JavaScript  xPathResult = document.evaluate("//span[@title='Processo de Demandas']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()  
    ELSE IF    '${funcionalidade}' == 'Viagens'
        Execute JavaScript  xPathResult = document.evaluate("(//div[@class='left formataNome'][contains(.,'Viagens')])[2]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click()   
    ELSE 
        Execute JavaScript  xPathResult = document.evaluate("//span[contains(@title,'${funcionalidade}')]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
        Execute JavaScript  xPathResult.singleNodeValue.click() 
    END
    Aguardar tela de carregamento


Clicar em Cadastrar
    FOR    ${botaoCadastrar}    IN    @{botoesCadastrar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoCadastrar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoCadastrar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Incluir
    FOR    ${botaoIncluir}    IN    @{botoesIncluir}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoIncluir}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoIncluir}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Salvar
    FOR    ${botaoSalvar}    IN    @{botoesSalvar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoSalvar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoSalvar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em OK no Modal
    FOR    ${botaoOkModal}    IN    @{botoesOkModal}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoOkModal}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoOkModal}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END
    Sleep    2
    
Clicar em Pesquisar
    FOR    ${botaoPesquisar}    IN    @{botoesPesquisar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoPesquisar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoPesquisar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Voltar
    FOR    ${botaoVoltar}    IN    @{botoesVoltar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoVoltar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoVoltar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Sim no Modal   
    FOR    ${botaoSimModal}    IN    @{botoesSimModal}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoSimModal}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoSimModal}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Não no Modal   
    FOR    ${botaoNaoModal}    IN    @{botoesNaoModal}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoNaoModal}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoNaoModal}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Adicionar
    FOR    ${botaoAdicionar}    IN    @{botoesAdicionar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoAdicionar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoAdicionar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Clicar em Editar
    Wait Until Element Is Visible    ${botaoEditar}
    Execute JavaScript  document.getElementById("${botaoEditar}").click(); 
    Aguardar tela de carregamento

Clicar em Finalizar
    Wait Until Element Is Visible    ${botaoFinalizar}
    Execute JavaScript  document.getElementById("${botaoFinalizar}").click(); 

Clicar em Fechar
    FOR    ${botaoFechar}    IN    @{botoesFechar}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoFechar}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoFechar}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Retornar a página anterior
    Go Back

Em nome, inserir "${nome}"
    Execute JavaScript  document.getElementById("${campoNome}").click();
    Input Text    ${campoNome}    ${nome}

Em Nome do Educando, informar "${Nome}"
    Execute JavaScript    document.getElementById("${campoNomeEducando}").click();
    Input Text    ${campoNomeEducando}    ${Nome}    
    
Em Sexo, selecionar "${Sexo}"
    Run Keyword If    '${Sexo}' == 'Selecione'  Execute JavaScript   $('#${campoSexo}').val("-1").trigger('chosen:updated');
    Run Keyword If    '${Sexo}' == 'Feminino'  Execute JavaScript   $('#${campoSexo}').val("1").trigger('chosen:updated');
    Run Keyword If    '${Sexo}' == 'Masculino'  Execute JavaScript   $('#${campoSexo}').val("2").trigger('chosen:updated');
    Run Keyword If    '${Sexo}' == 'Não informado'  Execute JavaScript   $('#${campoSexo}').val("3").trigger('chosen:updated');
    Execute JavaScript   $('#${campoSexo}').trigger('change');
    Aguardar tela de carregamento    

Em Carteira de Identidade ou R.N.E informar um documento válido
    ${rg}    FakerLibrary.RG    
    Input Text  ${campoIdentidade}  ${rg}

Em Órgão Emissor, selecionar "${orgaoEmissor}"
    Run Keyword If    '${orgaoEmissor}' == 'Selecione'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("-1").trigger('chosen:updated');
    Run Keyword If    '${orgaoEmissor}' == 'Carteira Nacional de Habilitação'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("67").trigger('chosen:updated');
    Run Keyword If    '${orgaoEmissor}' == 'Carteira de Estrangeiro'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("64").trigger('chosen:updated');
    Run Keyword If    '${orgaoEmissor}' == 'Documento Estrangeiro'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("59").trigger('chosen:updated');
    Run Keyword If    '${orgaoEmissor}' == 'SSP'  Execute JavaScript   $('#${campoOrgaoEmissor}').val("31").trigger('chosen:updated');
    Execute JavaScript   $('#${campoOrgaoEmissor}').trigger('change');
    Aguardar tela de carregamento    

Em campo Data de Nascimento, informar "${Data}"
    Execute JavaScript  document.getElementById("${campoDataDeNascimento}").click();
    Input Text    ${campoDataDeNascimento}    ${Data}

Clicar em Salvar Alterações
    Wait Until Element Is Visible    ${botaoSalvarAlteracoes}
    Execute JavaScript  document.getElementById("${botaoSalvarAlteracoes}").click(); 
    Aguardar tela de carregamento

Dormir
    Sleep    2

Aguardar carregamento Portal
    Wait Until Element Is Not Visible    wait    300

Gerar Certidão de Nascimento Aleatório
    Create Session    certidao    https://www.4devs.com.br/
    ${certidao}    POST On Session    certidao    ferramentas_online.php     data=${body}
    Set Suite Variable    ${certidaoAleatoria}    ${certidao.json()}

Clicar no campo com id "${idElemento}"
    Execute JavaScript  document.getElementById("${idElemento}").click();
    Aguardar tela de carregamento

Clicar no campo com Xpath "${xpathElemento}"
    Execute JavaScript  xPathResult = document.evaluate("${xpathElemento}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
    Execute JavaScript  xPathResult.singleNodeValue.click();
    Aguardar tela de carregamento

Selecionar a option "${optionDropdown}" no select/dropdown "${selectId}"
    Execute JavaScript   $("#${selectId}").val($('option:contains("${optionDropdown}")').val()).trigger('chosen:updated');
    Execute JavaScript   $('#${selectId}').trigger('change');
    Aguardar tela de carregamento

Fechar o modal de calendário
    Clicar no campo com Xpath "//button[@type='button'][contains(.,'Fechar')]"
    Aguardar tela de carregamento

Clicar em Meu Usuário
    Wait Until Element Is Visible    ${botaoUsuario}
    Execute JavaScript  document.getElementById("${botaoUsuario}").click(); 

Clicar em Trocar Perfil
    Wait Until Element Is Visible    ${trocarPerfilUsuario}
    Execute JavaScript  document.getElementById("${trocarPerfilUsuario}").click(); 
    Aguardar tela de carregamento

Em Ano Letivo, selecionar dois anos seguintes ao corrente
    Wait Until Element Is Visible    cphHeader_imgLogo
    ${anoAtual}     Get Current Date    result_format=%Y
    ${doisAnosSeguintes}    Evaluate     ${anoAtual}+2
    Selecionar a option "${doisAnosSeguintes}" no select/dropdown "${campoAnoLetivo}"
    Aguardar tela de carregamento   

Em Ano Letivo, selecionar o ano seguinte ao corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    ${anoSeguinte}    Evaluate     ${anoAtual}+1
    Selecionar a option "${anoSeguinte}" no select/dropdown "${campoAnoLetivo}"
    Aguardar tela de carregamento    

Em Ano Letivo, selecionar o ano corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Selecionar a option "${anoAtual}" no select/dropdown "${campoAnoLetivo}"
    Aguardar tela de carregamento 

Visualizar a mensagem: "${mensagem}"  
    Wait Until Page Contains   ${mensagem}    120

Clicar em Vincular
    Wait Until Element Is Visible    ${botaoVincular}
    Execute JavaScript  document.getElementById("${botaoVincular}").click(); 
    Aguardar tela de carregamento
    
Clicar em Cancelar
    Execute JavaScript  document.getElementById("${botaoCancelar}").click(); 
    Aguardar tela de carregamento

Em Turno, selecionar "${turnoTurma}"
    Selecionar a option "${turnoTurma}" no select/dropdown "${campoPeriodo}" 

Clicar em Efetuar Lançamento
    Clicar no campo com id "cphContent_btnEfetuar"

Em Etapa/Modalidade selecionar "${etapa/Modalidade}"
    Selecionar a option "${etapa/Modalidade}" no select/dropdown "${campoEtapaModaliodade}"    

Clicar em Limpar
    Execute JavaScript  document.getElementById("${botaoLimpar}").click(); 
    Aguardar tela de carregamento
    Sleep    3

Clicar no CheckBox Todos 
    Clicar no campo com Xpath "${checkBoxTodos}" 
    Aguardar tela de carregamento
    Sleep    1    

Clicar em Excluir
    Execute JavaScript  document.getElementById("${botaoExcluir}").click(); 
    Aguardar tela de carregamento
    Sleep    1

No campo CPF, inserir um CPF válido
    ${CPFPessoa}    FakerLibrary.cpf
    Set Suite Variable    ${CPFPessoa}
    Set Suite Variable    ${cpfFakeAluno}    ${CPFPessoa}
    Input Text  ${campoCPF}  ${CPFPessoa}


No campo CPF Responsável, inserir um CPF válido
    ${CPFPessoaResponsavel}    FakerLibrary.cpf
    Set Suite Variable    ${CPFPessoaResponsavel}    
    Set Suite Variable    ${cpfFakeAluno}    ${CPFPessoaResponsavel}
    Input Text  ${campoCPFResponsavel}  ${CPFPessoaResponsavel} 

Clicar em Inserir
    FOR    ${botaoInserir}    IN    @{botoesInserir}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoInserir}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoInserir}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END

Em Ano Letivo, selecionar o ano passado ao corrente
    ${anoAtual}     Get Current Date     result_format=%Y
    ${anoAnterior}     Evaluate      ${anoAtual}-1
    Selecionar a option "${anoAnterior}" no select/dropdown "${campoAnoLetivo}"
    Aguardar tela de carregamento 

Clicar em Imprimir
    Clicar no campo com id "${botaoImprimir}"
    Aguardar tela de carregamento

Em Endereço, em Cep, digitar "${cep}"
    Input Text  cphContent_txtCep    ${CEP}    
    Sleep    1


Em Endereço, em numero, digitar "${numero}"
    Input Text    txtEndNumero    ${numero}
    Sleep    2
    Aguardar tela de carregamento
    Input Text   txtEndNumero    ${numero}

Clicar em Aplicar
    Clicar no campo com id "${botaoAplicar}"
    Aguardar tela de carregamento

Em campo Escola selecionar "${escola}"
    Selecionar a option "${escola}" no select/dropdown "${campoEscola}"  
    Aguardar tela de carregamento


Clicar no campo CEP, inserir o CEP
    Wait Until Element Is Visible    ${campoCEP}
    Input Text   ${campoCEP}    18035‑380
    Clicar no campo com id "cphContent_ucEnderecos_lblEnderecoResidencial"
    Sleep    3

Clicar no campo Número, inserir o número 
    Input Text   ${campoNumeroCEP}   13
    Sleep    2
    Aguardar tela de carregamento
    Input Text   ${campoNumeroCEP}    13      


Em campo Ciclo selecionar "${ciclo}"
    Selecionar a option "${ciclo}" no select/dropdown "${campoCiclo}" 
    Aguardar tela de carregamento    