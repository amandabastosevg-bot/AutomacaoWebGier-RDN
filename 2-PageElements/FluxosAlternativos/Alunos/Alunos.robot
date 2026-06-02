*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${campoPesquisaPessoa}            cphContent_PesquisaPessoa_txtNome
${campoNumeroInep}                cphContent_txtCodigoInep
${campoNumeroRa}                  cphContent_txtRa
${campoDigitoRa}                  cphContent_txtDigitoRa  
${campoUfRa}                      cphContent_ddlUfRa  
${campoNumeroRm}                  cphContent_txtNumeroRm   
${campoNomeCadastroRapido}        cphContent_PessoaResponsavel_CadastroRapidoPessoa_txtNome
${campoDataCadastroRapido}        cphContent_PessoaResponsavel_CadastroRapidoPessoa_txtDataNascimento   
${campoSexoCadastroRapido}        cphContent_PessoaResponsavel_CadastroRapidoPessoa_ddlSexo      
${campoCpfCadastroRapido}         cphContent_PessoaResponsavel_CadastroRapidoPessoa_txtCpf   
${campoGrauPerentesco}            cphContent_ddlGrauParentesco
${campoRedeOrigem}                cphContent_ddlFormaIngresso
${botaoMatricularAluno}           cphContent_btnMatricularAluno 
${campoNomeCadastroPessoa}        cphContent_ucDadosPessoais_txtNomeCompleto
${campoDataNascimento}            txtDNasc      
${naoPossuiEmail}                 cphContent_ucDadosPessoais_chkNaoPossuiEmail
${campoSexoPessoa}                cphContent_ucDadosPessoais_ddlSexo
${campoNacionalidadePessoa}       cphContent_ucDadosPessoais_ddlNacionalidade
${campoUFNascimento}              cphContent_ucDadosPessoais_ddlUfNascimento
${campoCidade}                    cphContent_ucDadosPessoais_ddlCidadeNasc
${campoRG}                        cphContent_ucDocumentos_txtRg
${campoRGDigito}                  cphContent_ucDocumentos_txtRgDigito
${campoOrgaoEmissor}              cphContent_ucDocumentos_ddlOrgaoEmissor
${campoDataExpedicao}             cphContent_ucDocumentos_txtRgDExpedicao
${campoCorRaca}                   cphContent_ucDadosSociais_ddlCorPele


*** Keywords ***
Clicar no botão Nova Matrícula
    Clicar no campo com id "cphContent_btnMatricula"
    Aguardar tela de carregamento    
    Sleep    2

Em Matricular Aluno, em Busca Rápida, inserir "${nome}"
    Input Text    ${campoPesquisaPessoa}     ${nome}

Em Matricular Aluno, em Número Inep do Aluno, inserir "${inep}"
    ${codInepRandom}   Random Number   7    True
    Input Text    ${campoNumeroInep}    ${inep}${codInepRandom}

Em Matricular Aluno, em Número do Ra, inserir "${ra}"
    ${codRaRandom}   Random Number   10    True
    Input Password    ${campoNumeroRa}     ${ra}${codRaRandom} 
    Sleep    2
    
Em Matricular Aluno, em Dígito do Ra, inserir "${digitoRa}"
    ${codDigitoRaRandom}   Random Number   10    True
    Input Text    ${campoDigitoRa}     ${digitoRa}${codDigitoRaRandom}

Em Matricular Aluno, em UF do RA, selecionar "${UF}"
    Selecionar a option "${UF}" no select/dropdown "${campoUfRa}"

Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "${rm}"
    ${codRmRandom}   Random Number   10    True
    Input Text    ${campoNumeroRm}    ${rm}${codRmRandom} 

Em Matricular Aluno, em Tipo de Pesquisa, selecionar "${tipoPesquisa}"
    Selecionar a option "${tipoPesquisa}" no select/dropdown "cphContent_PessoaResponsavel_ddlTipoPesquisa"
    Aguardar tela de carregamento

Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    ${CPFResponsavelMatricula}    FakerLibrary.cpf
    Input Text  cphContent_PessoaResponsavel_txtCpf  ${CPFResponsavelMatricula}

Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "${nomePessoaMatricula}" 
    ${codPessoaRandom}   Random Number   6    True
    Input Text    ${campoNomeCadastroRapido}    ${nomePessoaMatricula} ${codPessoaRandom}

Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "${data}"
    Input Text    ${campoDataCadastroRapido}    ${data}
    Fechar o modal de calendário
    
Em Cadastro Rápido de Pessoa, em Sexo, selecionar "${sexo}"
    Selecionar a option "${sexo}" no select/dropdown "${campoSexoCadastroRapido}"
    
Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    ${CPFResponsavelCadastroRapido}    FakerLibrary.cpf
    Input Text  ${campoCpfCadastroRapido}   ${CPFResponsavelCadastroRapido}

Em Matricular Aluno, em Grau de Parentesco, selecionar "${grauParentesco}"
    Selecionar a option "${grauParentesco}" no select/dropdown "${campoGrauPerentesco}"

Em Matricular Aluno, Clicar na opção Responsável Legal
    Clicar no campo com id "cphContent_chkResponsavelLegal"
    Aguardar tela de carregamento

Em Matricular Aluno, Clicar em Inserir Responsável
    Clicar no campo com id "cphContent_btnInserirParente"
    Aguardar tela de carregamento

Em Matricular Aluno, em Rede de Origem, selecionar "${redeOrigem}"
    Selecionar a option "${redeOrigem}" no select/dropdown "${campoRedeOrigem}"
    Aguardar tela de carregamento
    Sleep    2

Em Matricular Aluno, em País de Origem, selecionar "${país}"
    Selecionar a option "${país}" no select/dropdown "cphContent_ddlPaisOrigem"    
    Aguardar tela de carregamento

Em Matricular Aluno, em UF , selecionar "${uf}"
    Selecionar a option "${uf}" no select/dropdown "cphContent_ddlUf"
    Aguardar tela de carregamento

Em Matricular Aluno, em Curso, selecionar "${curso}"
    Selecionar a option "${curso}" no select/dropdown "cphContent_ddlCurso"
    Aguardar tela de carregamento

Clicar no Botão Matricular Aluno 
    Clicar no campo com id "cphContent_btnMatricularAluno"
    Aguardar tela de carregamento

Clicar no Botão Pesquisar para a busca do Responsável
    Clicar no campo com id "cphContent_PessoaResponsavel_btnPesquisa"


Em Matricular Aluno, Clicar na turma EF 1C-M
    FOR     ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlConsulta_lblCodClasseTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     EF 1C-M      
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END

Em Cadastro de Pessoa, no campo Nome, inserir o nome "${nomePessoa}"
    ${codPessoaRandom}   Random Number   6    True
    Input Text    ${campoNomeCadastroPessoa}    ${nomePessoa}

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