*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot
Resource    ../../FluxosAlternativos/Pessoa/CadastroPessoa.robot

*** Variables ***
${campoNomeMotorista}                cphContent_PesquisarPessoa_txtNome
${campoDataMotorista}                cphContent_PesquisarPessoa_txtDNasc
${campoCnh}                 cphContent_txtCnh   
${campoCategotia}           cphContent_txtCategoria
${campoValidadeMotorista}            cphContent_txtValidade
${campoNomeCadastroPessoa}      cphContent_ucDadosPessoais_txtNomeCompleto



*** Keywords ***
Para o Morotista, em Cadastro de Pessoa, no campo Nome, inserir o nome "${nomePessoaMotorista}"
    Input Text    ${campoNomeCadastroPessoa}    ${nomePessoaMotorista}

Em Motorista, Em Busca Rápida, em Nome inserir "${nomeMotrista}"
    Input Text    ${campoNomeMotorista}    ${nomeMotrista}
    Sleep    1

Em Motorista, Em Busca Rápida, em Data de nascimento inserir "${data}"
    Input Text    ${campoDataMotorista}    ${data}
    Sleep    1


Em Motorista, Em Dados do Motorista, em CNH, inserir "${cnh}"
    Input Text    ${campoCnh}    ${cnh}
    Sleep    1

Em Motorista, Em Categoria, inserir "${categoria}"
    Input Text    ${campoCategotia}    ${categoria}
    Sleep    1


Em Motorista, Em Validade, inserir uma data do ano letivo corrente
    ${anoAtual}     Get Current Date    result_format=%Y
    Input Text    ${campoValidadeMotorista}      31/12${anoAtual}
    text
    Aguardar tela de carregamento 

Em Motorista, clicar no "checkbox"
    Clicar no campo com id "cphContent_chkMotorista"
    Aguardar tela de carregamento


Em Mototista, em consulta do Motorista, clicar na ação Editar
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlConsulta_lblNomeTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  MOTORISTA AUTOMAÇÃO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END



Em Mototista, em consulta do Motorista, clicar na ação Excluir 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_dtlConsulta_lblNomeTd_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}  MOTORISTA AUTOMAÇÃO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkExcluir_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Motorista, em Motorista, inserir "${nome}"
    Input Text    cphContent_txtMotorista    ${nome}
    Sleep    1


Em Motorista, Em Validade, inserir uma data inválida "${data}"
    Input Text    ${campoValidadeMotorista}     ${data}
    Sleep    2