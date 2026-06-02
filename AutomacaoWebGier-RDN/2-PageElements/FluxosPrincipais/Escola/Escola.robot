*** Settings ***
Library    SeleniumLibrary
Library    String
Library    DateTime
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
${botaoLocalizarCoordenadas}        cphContent_btnLocalizarCoordenadas
    


*** Keywords *** 

Em Escola, em Consulta, clicar em Ações e Visualizar
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlEscola_lblNomeEscola_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO  
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_lnkVisualizar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Escola, em Consulta, clicar em Ações e Editar
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlEscola_lblNomeEscola_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO  
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_lnkEditar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Escola, em Consulta, clicar em Ações e Inativar
        FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlEscola_lblNomeEscola_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO  
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_lnkInativar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END


Em Escola, em Consulta, clicar em Ações e Ativar
    FOR  ${index}    IN RANGE    0    20
    ${busca}  Set Variable    cphContent_dtlEscola_lblNomeEscola_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EM PROFESSOR DR OSNY FLEURY DA SILVEIRA  
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_A2_${index}").click();
            Execute JavaScript  document.getElementById("cphContent_dtlEscola_lnkAtivar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END

Em Escola, em Endereço, clicar em Selecionar Cooordenadas
    Clicar no campo com id "cphContent_btnLocalizarCoordenadas"    
    Aguardar tela de carregamento



Em Escola, em Situação, selecionar Inativo
    Clicar no campo com id "cphContent_radioStatus_1"
    Aguardar tela de carregamento


Em Escola, em consulta visualizar a escola "${Escola}"
    Wait Until Page Contains    ${Escola}

Em Escola, em Cod. UE(INEP), digitar "${cod}"
    Input Text    cphContent_txtInep    ${cod}

Em Escola, em Cod. UE(SED), digitar "${cod}"
    Input Text    cphContent_txtCie    ${cod}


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

Em Escola, em Etapa/Modalidade, selecionar "Educação Infantil", "EJA - 1º Semestre", "EJA - 2º Semestre" e "Ensino Fundamental"
    Clicar no campo com id "cphContent_rptTiposEnsino_lblTipo_6"        
    Clicar no campo com id "cphContent_rptTiposEnsino_ckbTipo_3"   
    Clicar no campo com id "cphContent_rptTiposEnsino_ckbTipo_4"   
    Clicar no campo com id "cphContent_rptTiposEnsino_ckbTipo_7"   

Em Escola, em CEP, inserir "${CEP}"
    Input Text    cphContent_txtCep   ${CEP}
    Clicar no campo com id "cphContent_txtEndereco"
    Aguardar tela de carregamento

Em Escola, em Número, inserir "${numeroCEP}"
    Input Text   txtEndNumero    ${numeroCEP}
    Sleep    2
    Aguardar tela de carregamento
    Input Text   txtEndNumero   ${numeroCEP}

Em Escola, clicar em Localizar Coordenadas
    Clicar no campo com id "${botaoLocalizarCoordenadas}"
    Aguardar tela de carregamento


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 1º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO)  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 1º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  

Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 2º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO) 
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 2º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 3º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO)  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 3º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 4º ANO - COMPLEMENTAR (4º E 5º ANO) 
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 4º ANO - COMPLEMENTAR (4º E 5º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 5º ANO - COMPLEMENTAR (4º E 5º ANO)
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 5º ANO - COMPLEMENTAR (4º E 5º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 6º ANO - INTERMEDIÁRIO (6º E 7º ANO)
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 6º ANO - INTERMEDIÁRIO (6º E 7º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 7º ANO - INTERMEDIÁRIO (6º E 7º ANO) 
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    ENSINO FUNDAMENTAL - 7º ANO - INTERMEDIÁRIO (6º E 7º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 8º ANO - CONSOLIDAÇÃO (8º E 9º ANO)
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	ENSINO FUNDAMENTAL - 8º ANO - CONSOLIDAÇÃO (8º E 9º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 9º ANO - CONSOLIDAÇÃO (8º E 9º ANO)
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	ENSINO FUNDAMENTAL - 9º ANO - CONSOLIDAÇÃO (8º E 9º ANO)
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I 
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}   	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  
    
Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END      

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END         

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END         

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Escolas, em Tipo de Alimentação, selecionar Fundamental e Eja    
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_0"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_1"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_2"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_3"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_4"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_5"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_6"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_7"
    Clicar no campo com id "cphContent_rptTipoMerenda_ckbTipo_8"
    Sleep    1

Em Escolas, em Tipo de Lançamento de Alimentação, selecionar Fundamental e Eja   
    Clicar no campo com id "cphContent_rptTipoLancamentoMerenda_ckbTipo_0"
    Clicar no campo com id "cphContent_rptTipoLancamentoMerenda_ckbTipo_1"
    Clicar no campo com id "cphContent_rptTipoLancamentoMerenda_ckbTipo_2"
    Clicar no campo com id "cphContent_rptTipoLancamentoMerenda_ckbTipo_3"
    Clicar no campo com id "cphContent_rptTipoLancamentoMerenda_ckbTipo_4"
    Sleep    1



Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I 
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}   	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  
    
Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END      

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END         

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END         

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I  
    FOR  ${index}    IN RANGE    0    160
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    160
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    160
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    

Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    


Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II
    FOR  ${index}    IN RANGE    0    150
    ${busca}  Set Variable    cphContent_rptCiclosEscola_lblCiclos_${index}
    ${resultado}    Run Keyword And Return Status   Element Text Should Be     ${busca}    	EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II
        IF  ${resultado} 
            Execute JavaScript  document.getElementById("cphContent_rptCiclosEscola_ckbCiclos_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Escola, em Latitude, validar se aparece a informação no campo 
    Wait Until Element Contains    txtLatitude    -19,7419000000       

Em Escola, em Longitude, validar se aparece a informação no campo    
    Wait Until Element Contains    txtLongitude    -44,0926000000  