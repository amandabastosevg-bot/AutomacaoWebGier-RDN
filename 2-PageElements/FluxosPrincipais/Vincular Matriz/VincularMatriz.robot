
*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot


*** Variables ***


*** Keywords *** 
Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EF CICLO I - 1º ANO AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EF CICLO I - 1º ANO AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   



Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EF CICLO II - 6º ANO AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EF CICLO II - 6º ANO AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END   


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EI PRE ESCOLA - AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EI PRE ESCOLA - AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END      


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EI BERCARIO - AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EI BERCARIO - AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END       



Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EJA 1º SEMESTRE CICLO I TERMO 1 - 1ª SÉRIE AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA 1º SEMESTRE CICLO I TERMO 1 - 1ª SÉRIE AUTOMACAO
        IF  ${resultado}
            Execute JavaScript  document.getElementById("cphContent_dtlMatrizCurricular_lbtSelecionar_${index}").click();
            Aguardar tela de carregamento   
            Exit For Loop
        END
    END       


Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EJA 1º SEMESTRE CICLO II TERMO 9 - 5ª SÉRIE AUTOMACAO
    FOR  ${index}    IN RANGE    0    20
    ${busca}    Set Variable    cphContent_dtlMatrizCurricular_lblProgramaCurricular_${index}    
    ${resultado}    Run Keyword And Return Status   Element Text Should Be    ${busca}   EJA 1º SEMESTRE CICLO II TERMO 9 - 5ª SÉRIE AUTOMACAO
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






