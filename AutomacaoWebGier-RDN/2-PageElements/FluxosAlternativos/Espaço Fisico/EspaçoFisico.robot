*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
@{botoesSimEspacoFisico}    cphContent_Mensagem_Padrao_btnSim
${botaoFuncionamento}             cphContent_btnFuncionamento
${Secretaria}                     //a[contains(@class,'lbtGrid')]
${botaoAdicionarEstrutura}        cphContent_btnAdicionarDentroEstrutura
${botaoAcoesEspacoFisico}         cphContent_dtlPeriodo_A2_0
${botaoEditarEspacoFisico}        cphContent_btnEditar 
${botaoAlterarEspacoFisico}       cphContent_btnAdd
${TipoEStrutura}                  //li[@class='active-result result-selected highlighted'][contains(.,'Sala de Aula')]


*** Keywords ***
Em Espaço Fisico, clicar no botão "Funcionamento"
    Execute JavaScript    document.getElementById("${botaoFuncionamento}").click();
    Aguardar tela de carregamento

Em Horário de Funcionamento Início, inserir o valor "${funcionamentoInicio}"
    Input Text    cphContent_txtInicioFuncionamento    ${funcionamentoInicio}

Em Horário de Funcionamento Fim, inserir o valor "${funcionamentoFim}"
    Input Text    cphContent_txtFimFuncionamento    ${funcionamentoFim}
    Sleep    2

Em Espaço Fisíco, em Estrutura clicar em "${Secretaria}"
    FOR     ${index}    IN RANGE    0    70
    ${busca}    Set Variable    cphContent_dtlEstruturas_lblEstruturasTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     SECRETARIA DE EDUCAÇÃO DE COTIA    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlEstruturas_lnkEstruturasTd_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2

Em Adicionar Nova Estrutura, Em Sigla, inserir "${SiglaSala}"
    Set Test Variable    ${SiglaSala}
    Wait Until Element Is Visible    cphContent_EstruturaAdicionar1_txtSigla
    Clear Element Text    cphContent_EstruturaAdicionar1_txtSigla
    Input Text    cphContent_EstruturaAdicionar1_txtSigla   ${SiglaSala}

Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "${NomeEstrutura}"
    Set Test Variable    ${NomeEstrutura}
    Wait Until Element Is Visible    cphContent_EstruturaAdicionar1_txtNomeEstrutura
    Clear Element Text    cphContent_EstruturaAdicionar1_txtNomeEstrutura 
    Input Text    cphContent_EstruturaAdicionar1_txtNomeEstrutura   ${NomeEstrutura}

Em Adicionar Nova Estrutura, Em Número da Sala inserir "${NumeroSala}"
    Set Test Variable    ${NumeroSala}
    Wait Until Element Is Visible    cphContent_EstruturaAdicionar1_txtNumeroSala
    Clear Element Text    cphContent_EstruturaAdicionar1_txtNumeroSala
    Input Text    cphContent_EstruturaAdicionar1_txtNumeroSala   ${NumeroSala}

Clicar no botão "Adicionar Estrutura Abaixo"
    Execute JavaScript    document.getElementById("${botaoAdicionarEstrutura}").click();
    Sleep    2
    Aguardar tela de carregamento

Em Espaço Fisíco, selecionar o botão "Ações"   
    Clicar no campo com id "${botaoAcoesEspacoFisico}"

Em Espaço Fisíco, Espaço Físico da Estrutura, selecionar o botão "Editar"
    Execute JavaScript    document.getElementById("${botaoEditarEspacoFisico}").click();
    Sleep    2
    Aguardar tela de carregamento

Em Espaço Fisíco, clicar em Alterar
    Execute JavaScript    document.getElementById("${botaoAlterarEspacoFisico}").click();
    Sleep    2
    Aguardar tela de carregamento

Em Adicionar Nova Estrutura, clicar no botão Salvar
    Clicar no campo com id "cphContent_EstruturaAdicionar1_btnSalvar"

Em Espaço Fisíco, selecionar o botão "Excluir"
    Clicar no campo com id "cphContent_dtlPeriodo_lkbDelete_0"

Em Espaço Fisíco, em Estrutura selecionar EM JORNALISTA MARIA DO CARMO DE ALMEIDA
    FOR     ${index}    IN RANGE    0    150
    ${busca}    Set Variable    cphContent_dtlEstruturas_lblEstruturasTd_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}     EM JORNALISTA MARIA DO CARMO DE ALMEIDA    
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlEstruturas_lnkEstruturasTd_${index}").click();
            Aguardar tela de carregamento  
            Exit For Loop
        END
    END
    Sleep    2
    
Em Espaço Fisíco, em Estrutura selecionar SALA DE AULA AUTOMAÇÃO
    Clicar no campo com id "cphContent_dtlEstruturas_lnkEstruturasTd_57"

Em Espaço Fisíco, Clicar em Sim no Modal
...    FOR    ${botaoSimEspacoFisico}    IN    @{botoesSimEspacoFisico}
        ${encontrarBotaoCorreto}    Run Keyword And Return Status    Wait Until Element Is Visible    ${botaoSimEspacoFisico}    1
        IF    ${encontrarBotaoCorreto}
            Execute JavaScript  document.getElementById("${botaoSimEspacoFisico}").click();
            Aguardar tela de carregamento
            Exit For Loop  
        END
    END
    Sleep    2


