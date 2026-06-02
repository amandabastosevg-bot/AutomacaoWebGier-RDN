
*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***


*** Keywords *** 
Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em FUNDAMENTAL 1º ANO AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   FUNDAMENTAL 1º ANO AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   



Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em FUNDAMENTAL 6º ANO AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   FUNDAMENTAL 6º ANO AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO INFANTIL - PRÉ ESCOLA - 2º PERIODO - AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO INFANTIL - PRÉ ESCOLA - 2º PERIODO - AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END      


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE (2º ANO) AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE (2º ANO) AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END       


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE (2º ANO) AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE (2º ANO) AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END 


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EJA 2º SEMESTRE CICLO I TERMO 1 - 1ª SÉRIE AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA 2º SEMESTRE CICLO I TERMO 1 - 1ª SÉRIE AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    



Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EJA 2º SEMESTRE CICLO II TERMO 9 - 5ª SÉRIE AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA 2º SEMESTRE CICLO II TERMO 9 - 5ª SÉRIE AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END    

Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EJA ANUAL CICLO I TERMO 9 - 1/2ª SÉRIE AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA ANUAL CICLO I TERMO 9 - 1/2ª SÉRIE AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END        

Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO ESPECIAL EXCLUSIVA AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EDUCAÇÃO ESPECIAL EXCLUSIVA AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END 

Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em ATENDIMENTO EDUCACIONAL ESPECIALIZADO AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   ATENDIMENTO EDUCACIONAL ESPECIALIZADO AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END     






