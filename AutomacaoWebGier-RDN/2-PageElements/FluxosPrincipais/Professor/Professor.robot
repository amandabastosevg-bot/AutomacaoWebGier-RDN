*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***


*** Keywords ***
Em Professor, em Pesquisa, em Nome iserir "${nome}"  
    Input Text    cphContent_PesquisaPessoa_txtNome    ${nome}
    Sleep    2

Em Professor, em Pesquisar, selecionar o Professor Automação    
    Clicar no campo com id "cphContent_PesquisaPessoa_dtlConsultaPessoa_lbtSelecionar_0"
    Aguardar tela de carregamento

Em Professor, em Componente Curricular, selecionar "${componente}"
    Execute JavaScript   $('#cphContent_lbDisciplina [value="206"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="207"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="208"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="210"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="211"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="212"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="213"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="215"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="229"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="269"]').attr('selected', true);
    Execute JavaScript   $('#cphContent_lbDisciplina [value="272"]').attr('selected', true);
    Execute JavaScript   $("#cphContent_lbDisciplina").trigger("chosen:updated");   
    Aguardar tela de carregamento

Em Professor, na pesquisa, clicar em Vincular Professor 
    Clicar no campo com id "cphContent_dtlConsultaProfessor_lbtSelecionar_0"
    Clicar no campo com id "cphContent_btnVincularProf"
    Aguardar tela de carregamento

Em Professor, em Situação, selecionar "${situcao}"
    Selecionar a option "${situcao}" no select/dropdown "cphContent_ddlStatus"
    Aguardar tela de carregamento

Em Professor, em Busca da Escola, inserir "${escola}"  
    Input Text    cphContent_BuscaEscola_txtNomeEscola    ${escola}


Em Professor, na pesquisa, selecionar a escola EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO 
    FOR  ${index}    IN RANGE    0    40
    ${busca}    Set Variable    cphContent_BuscaEscola_dtlConsulta_lblNomeEscola_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}    EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO 
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_BuscaEscola_dtlConsulta_hfIdEstrutura_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END  


Em Professor, na pesquisa, inserir "${professor}"
    Input Text    cphContent_txtNomeProfessor    ${professor}
    Sleep    2