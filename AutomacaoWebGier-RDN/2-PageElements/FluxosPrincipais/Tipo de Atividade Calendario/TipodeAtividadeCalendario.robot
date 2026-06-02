*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${botaoAcoesTipodeAtividade}                 cphContent_dtlConsulta_lbtSelecionar_0  
${campoAcoesEditarTipodeAtividade}           cphContent_dtlConsulta_lnkEditar_0 
${campoAcoesExluirTipodeAtividade}           cphContent_dtlConsulta_lnkExcluir_0 



*** Keywords *** 
Em Tipo de Atividade, Em descrição, digitar a descrição "${Descrição}" 
    Set Suite Variable    ${Descrição}
    Input Text    cphContent_txtDescricao    ${Descrição} 
    Sleep    2   

Em Tipo de Atividade, Em cor, selecionar "${cor}"
    Selecionar a option "${cor}" no select/dropdown "cphContent_ddlCor"
    Aguardar tela de carregamento
    Sleep    2

Em Tipo de Atividade, Em dia letivo, selecionar "${Não}"
    Selecionar a option "${Não}" no select/dropdown "cphContent_ddlDiaLetivo"
    Aguardar tela de carregamento
    Sleep    2

Em Tipo de Atividade, Selecionar a Modalidade Atendimento Educacional Especializado 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_0"
    Aguardar tela de carregamento
    
Em Tipo de Atividade, Selecionar a Modalidade Atividade Complementar 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_1"
    Aguardar tela de carregamento

Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 1º Semestre 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_2"
    Aguardar tela de carregamento
    

Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 2º Semestre 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_3"
    Aguardar tela de carregamento

Em Tipo de Atividade, Selecionar a Modalidade Educação Infantil 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_4"
    Aguardar tela de carregamento

Em Tipo de Atividade, Selecionar a Modalidade Ensino Fundamental 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_5"
    Aguardar tela de carregamento

Em Tipo de Atividade, Selecionar a Modalidade Ensino Técnico Modular 1º Semestre
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_6"
    Aguardar tela de carregamento
    

Em Tipo de Atividade, Em Quantidade Mínima inserir "${quantidadeMinima}"
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_0    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_1    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_2    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_3    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_4    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_5    ${quantidadeMinima}
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_6    ${quantidadeMinima}


Em Tipo de Atividade, Em liberado para a escola, Selecionar "${Não}"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_0_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_1_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_2_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_3_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_4_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_5_chosen"
    Selecionar a option "${Não}" no select/dropdown "cphContent_dtlModalidade_ddlLiberadoEscola_6_chosen"

Em Tipo de Atividade, Em Consulta, Em descrição, inserir o Tipo de Atividade Cadastrada
    Input Text    cphContent_txtDescricao    ${Descrição}


Em Tipo de Atividade, Clicar em Ações e Editar
    Execute JavaScript  xPathResult = document.evaluate("//a[@id='cphContent_dtlConsulta_lnkEditar_0']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);
    Execute JavaScript  xPathResult.singleNodeValue.click()
    Execute JavaScript  document.getElementById("cphContent_dtlConsulta_lnkEditar_0").click();
    Aguardar tela de carregamento

Em Tipo de Atividade, Em Editar, digitar a descrição "${descriçãoEditado}"
    Set Suite Variable    ${descriçãoEditado}
    Input Text    cphContent_txtDescricao    ${descriçãoEditado}
    


Em Editar Tipo de Atividade, Em dia letivo, selecionar "${Sim}"
    Selecionar a option "${Sim}" no select/dropdown "cphContent_ddlDiaLetivo"
    Aguardar tela de carregamento
    Sleep    2

Em Editar Tipo de Atividade, Selecionar a Quantidade Mínima 5
    Input Text    cphContent_dtlModalidade_txtQuantidadeMinima_0    5

Em Editar Tipo de Atividade, Remover a Modalidade Atendimento Educacional Especializado 
    Clicar no campo com id "cphContent_dtlModalidade_chkModalidade_0"
    Aguardar tela de carregamento

Em Editar Tipo de Atividade, Em liberado para a escola, Selecionar "${Sim}"
    Selecionar a option "${Sim}" no select/dropdown "cphContent_ddlDiaLetivo"
    Aguardar tela de carregamento
    Sleep    2

Em Editar Tipo de Atividade, no campo Descrição, inserir a Atividade Editada    
     Input Text    cphContent_txtDescricao    ${descriçãoEditado}

Em Tipo de Atividade, Clicar em Ações e Excluir
   Clicar no campo com id "cphContent_dtlConsulta_A2_0"
   Clicar no campo com id "cphContent_dtlConsulta_lnkExcluir_0"
   
    






                                   
    
  