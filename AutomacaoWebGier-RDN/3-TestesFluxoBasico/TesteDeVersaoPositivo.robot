*** Settings ***
Resource         ../1-Hooks/1-Principal.robot
Resource         ../2-PageElements/FluxosPrincipais/Pessoa/Pessoa.robot
Resource         ../2-PageElements/FluxosPrincipais/Matriz Curricular/MatrizCurricular.robot
Resource         ../2-PageElements/FluxosPrincipais/Espaço Fisico/EspacoFisico.robot
Resource         ../2-PageElements/FluxosPrincipais/Gerir Lançamentos/GerirLancamentos.robot
Resource         ../2-PageElements/FluxosPrincipais/Vincular Matriz/VincularMatriz.robot
Resource         ../2-PageElements/FluxosPrincipais/Tipo de Atividade Calendario/TipodeAtividadeCalendario.robot    
Resource         ../2-PageElements/FluxosPrincipais/Processo de Matrícula/Processo de Matrícula.robot    
Resource         ../2-PageElements/FluxosPrincipais/Configurações Gerais/ConfiguracoesGerais.robot
Resource         ../2-PageElements/FluxosPrincipais/Calendario Escolar - Secretaria/CalendarioEscolarSecretaria.robot
Resource         ../2-PageElements/FluxosPrincipais/Programação de Processo/ProgramacaodoProcesso.robot   
Resource         ../2-PageElements/FluxosPrincipais/Escola/Escola.robot
Resource         ../2-PageElements/FluxosPrincipais/Configuração de Registro de Aula/ConfiguraçãoDeRegistroDeAula.robot
Resource         ../2-PageElements/FluxosPrincipais/Processo de Transferência/ProcessoDeTransferencia.robot
Resource         ../2-PageElements/FluxosPrincipais/Tipo de Grade/TipoDeGrade.robot
Resource         ../2-PageElements/FluxosPrincipais/Gerencimento de Lista Piloto/GerenciamentoDeListaPiloto.robot
Resource         ../2-PageElements/FluxosPrincipais/Professor/Professor.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/RelacaoDeAlunosComNecessidadesEspeciais.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/RelatorioDeBeneficiaroDePromagramasEducacionaiseSocioEduc.robot
Resource         ../2-PageElements/FluxosPrincipais/Solicitações de Transferencia/SolicitacoesDeTransferencia.robot
Resource         ../2-PageElements/FluxosPrincipais/Biblioteca/Biblioteca.robot
Resource         ../2-PageElements/FluxosPrincipais/Competencias/Competencias.robot
Resource         ../2-PageElements/FluxosPrincipais/Liberação de Aula/LiberacaoDeAula.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/RelacaoDeAlunosMatriculados.robot
Resource         ../2-PageElements/FluxosPrincipais/Escola Autorizada/EscolaAutorizada.robot
Resource         ../2-PageElements/FluxosPrincipais/Turmas/Turma.robot
Resource         ../2-PageElements/FluxosPrincipais/Alunos/Alunos.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/ListaPiloto.robot
Resource         ../2-PageElements/FluxosPrincipais/Controle Diário de Frequência/ControleDiarioDeFrequencia.robot
Resource         ../2-PageElements/FluxosPrincipais/Calendário Escolar - Escola/CalendarioEscolarEscola.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/RelatórioAtestadoDeEscolaridade.robot
Resource         ../2-PageElements/FluxosPrincipais/Relatórios de Gestão/ListaPilotoPaisagem.robot
Resource         ../2-PageElements/FluxosPrincipais/Configurar Avaliação/ConfigurarAvaliação.robot
Resource         ../2-PageElements/FluxosPrincipais/Motorista/Motorista.robot
Resource         ../2-PageElements/FluxosPrincipais/Grade de Aula/GradeDeAula.robot
Resource         ../2-PageElements/FluxosPrincipais/Gestão de Calendário Escolar Validação/GestaoCalendarioEscolarValidacao.robot


Test Setup       Abrir o navegador
Test Teardown    Fechar o navegador

#robot -d ./3-TestesFluxoBasico/results ./3-TestesFluxoBasico/TesteDeVersaoPositivo.robot

*** Test Cases ***
Cenário 01: Acesso ao Sistema – Tela de Login perfil Escola - TESTE
    [Documentation]    Esse teste verifica se é possível efetuar login no Gier
    ...                Com o usuário e senha especificados
    [Tags]             Login | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"  
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "ALICE" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"


Cenário 02: Acesso ao Sistema – Tela de Login perfil Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar login no Gier
    ...                Com o usuário e senha especificados
    [Tags]             Login | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"  
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"    

Cenário 03: Funcionalidade Escola
    [Documentation]    Esse teste verifica se é possível Visualizar e Editar uma Escola criada
    [Tags]             Escola - Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Escola"
    Clicar em Cadastrar
    Em Escola, em Cod. UE(INEP), digitar "31003247"
    Em Escola, em Cod. UE(SED), digitar "31003247"
    Em Escola, em Tipo de Estabelecimento, selecionar "ESCOLA"
    Em Escola, em Esfera, selecionar "Municipal"
    Em Escola, em Razão Social, inserir "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO"
    Em Escola, em Nome da Escola, inserir "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO"
    Em Escola, em Sigla, inserir "OFSPDE"
    Em Escola, em Etapa/Modalidade, selecionar "Educação Infantil", "EJA - 1º Semestre", "EJA - 2º Semestre" e "Ensino Fundamental"
    Em Escola, em CEP, inserir "33840-112"
    Em Escola, em Número, inserir "1"
    Em Escola, em Correio Eletônico, inserir "testeautomacaopositivo@teste.com.br"    
    Em Escola, clicar em Incluir correio eletrônico   
    Em Escola, em Tipo do Telefone, selecionar "Comercial"
    Em Escola, em DDD, inseirir "31"
    Em Escola, em Telefone, inserir "3277-6028"
    Em Escola, clicar em Adicionar Número 
    Em Escola, em Região Geográfica, selecionar "MG- RIBEIRÃO DAS NEVES"
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 1º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO) 
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 2º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO) 
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 3º ANO - ALFABETIZAÇÃO (1º, 2º E 3º ANO) 
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 4º ANO - COMPLEMENTAR (4º E 5º ANO)
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 5º ANO - COMPLEMENTAR (4º E 5º ANO)
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 6º ANO - INTERMEDIÁRIO (6º E 7º ANO)
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 7º ANO - INTERMEDIÁRIO (6º E 7º ANO)
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 8º ANO - CONSOLIDAÇÃO (8º E 9º ANO)
    Em Escolas, em Ciclos da escola, selecionar ENSINO FUNDAMENTAL - 9º ANO - CONSOLIDAÇÃO (8º E 9º ANO)

    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II

    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 1º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 2º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 3º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 4º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 5º ANO - ENSINO FUNDAMENTAL I
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 6º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 7º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 8º ANO - ENSINO FUNDAMENTAL II
    Em Escolas, em Ciclos da escola, selecionar EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE - 9º ANO - ENSINO FUNDAMENTAL II

    Em Escolas, em Tipo de Alimentação, selecionar Fundamental e Eja  
    Em Escolas, em Tipo de Lançamento de Alimentação, selecionar Fundamental e Eja    
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro realizado com sucesso !"
    Clicar em OK no Modal

    Em Escola, em Nome da Escola, inserir "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Escola, em Consulta, clicar em Ações e Editar
    Em Escola, clicar em Localizar Coordenadas
    Clicar em Salvar
    Visualizar a mensagem: "Alteração Realizada com Sucesso"
    Clicar em OK no Modal

    Clicar em Limpar
    Em Escola, em Nome da Escola, inserir "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Escola, em Consulta, clicar em Ações e Visualizar 
    Clicar em Voltar

Cenário 04: Funcionalidade Configurações Gerais – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar as confirações nas Configurações Gerais
    [Tags]             Configurações Gerais - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Painel de Configurações"
    Entrar na funcionalidade "Configurações Gerais"
    Clicar em Salvar
    Visualizar a mensagem: "Configuração salva com sucesso."
    Clicar em OK no Modal

Cenário 05: Funcionalidade Espaço Físico - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Espaço Físico - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Estrutura"
    Entrar na funcionalidade "Espaço Físico"
    Em Espaço Fisíco, em Estrutura clicar em "SECRETARIA MUNICIPAL DE EDUCAÇÃO"
    Em Espaço Fisico, clicar no botão "Funcionamento"    
    Em Ano Letivo, selecionar o ano corrente
    Em Turno, selecionar "MANHÃ"
    Em Horário de Funcionamento Início, inserir o valor "07:00"
    Em Horário de Funcionamento Fim, inserir o valor "11:40"
    Clicar em Adicionar
    Clicar em OK no Modal
    Em Espaço Fisíco, selecionar o botão "Ações"    
    Em Espaço Fisíco, selecionar o botão "Editar"
    Em Horário de Funcionamento Início, inserir o valor "09:00"
    Em Horário de Funcionamento Fim, inserir o valor "13:00"
    Em Espaço Fisíco, clicar em Alterar
    Clicar em OK no Modal
    Em Espaço Fisíco, selecionar o botão "Ações"
    Em Espaço Fisíco, selecionar o botão "Excluir" 
    Clicar em Sim no Modal
    Clicar em OK no Modal 
    Clicar em Voltar

    Em Espaço Fisíco, em Estrutura selecionar "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO"
    Em Espaço Fisico, clicar no botão "Funcionamento"    
    Em Ano Letivo, selecionar o ano corrente
    Em Turno, selecionar "MANHÃ"
    Em Horário de Funcionamento Início, inserir o valor "07:00"
    Em Horário de Funcionamento Fim, inserir o valor "11:40"
    Clicar em Adicionar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Turno, selecionar "TARDE"
    Em Horário de Funcionamento Início, inserir o valor "13:00"
    Em Horário de Funcionamento Fim, inserir o valor "17:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Clicar em Voltar

    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SLA"
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA DE AULA AUTOMACAO 1"
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "1"
    Em Adicionar Nova Estrutura, Em tipo de estrutura selecionar "Sala de Aula"    
    Em Adicionar Nova Estrutura, Em Descrição, inserir "SALA DE AULA AUTOMACAO 1"    
    Em Adicionar Nova Estrutura, clicar no botão Salvar    
    Clicar em OK no Modal

    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SLA"
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA DE AULA AUTOMACAO 2"
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "2"
    Em Adicionar Nova Estrutura, Em tipo de estrutura selecionar "Sala de Aula"    
    Em Adicionar Nova Estrutura, Em Descrição, inserir "SALA DE AULA AUTOMACAO 2"    
    Em Adicionar Nova Estrutura, clicar no botão Salvar    
    Clicar em OK no Modal

    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SLA"
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA DE AULA AUTOMACAO 3"
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "3"
    Em Adicionar Nova Estrutura, Em tipo de estrutura selecionar "Sala de Aula"    
    Em Adicionar Nova Estrutura, Em Descrição, inserir "SALA DE AULA AUTOMACAO 3"    
    Em Adicionar Nova Estrutura, clicar no botão Salvar    
    Clicar em OK no Modal

    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SLA"
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA DE AULA AUTOMACAO 4"
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "4"
    Em Adicionar Nova Estrutura, Em tipo de estrutura selecionar "Sala de Aula"    
    Em Adicionar Nova Estrutura, Em Descrição, inserir "SALA DE AULA AUTOMACAO 4"    
    Em Adicionar Nova Estrutura, clicar no botão Salvar    
    Clicar em OK no Modal
    
    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SLA"
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA DE AULA AUTOMACAO 5"
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "5"
    Em Adicionar Nova Estrutura, Em tipo de estrutura selecionar "Sala de Aula"    
    Em Adicionar Nova Estrutura, Em Descrição, inserir "SALA DE AULA AUTOMACAO 5"    
    Em Adicionar Nova Estrutura, clicar no botão Salvar    
    Clicar em OK no Modal


    Visualizar a mensagem: "Nenhum registro foi encontrado."
    
Cenário 06: Funcionalidade Matriz Curricular Fundamental 01º Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "FUNDAMENTAL 1º ANO AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Na Matriz Curricular, em Curso, selecionar "Alfabetização (1º, 2º e 3º ano)"
    Na Matriz Curricular, em Ciclo, selecionar "1º Ano"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Sim"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0 A 100"
    Na Matriz Curricular, em Dias Posteriores, digitar "30"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F."    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "15"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "15"
    Na Matriz Curricular, em Descrição Aprovado, digitar "Aprovado"
    Na Matriz Curricular, em Descrição Reprovado, digitar "Reprovado"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "40"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 
    
    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA PORTUGUESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ARTE"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "2"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "3"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS DA NATUREZA, MATEMÁTICA E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "CIÊNCIAS"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "4"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar      

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "GEOGRAFIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "5"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar     


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "HISTÓRIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "6"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 



    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal

    Verificar se a tela foi direcionada a tela de consulta da Matriz Curricular    
    Clicar em Limpar
    Na Matriz Curricular, em Consulta, pesquisar a Matriz Curricular cadastrada   
    Em Etapa/Modalidade selecionar "Ensino Fundamental"     
    Clicar em Pesquisar  
    Na Matriz Curricular, em Consulta, no grid clicar na ação Criar Cópia da Matriz   
    Visualizar a mensagem: "Deseja realmente criar uma cópia da Matriz Selecionada?"   
    Clicar em Sim no Modal  
    Na Matriz Curricular, em Nome da Matriz Curricular Copia, digitar "FUNDAMENTAL 1º ANOAUTOMACAO - CÓPIA UM"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F" 
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso!"
    Clicar em OK no Modal

    Verificar se a tela foi direcionada a tela de consulta da Matriz Curricular  
    Clicar em Limpar 
    Na Matriz Currilar, em Consulta, pesquisar a Matriz Curricular cadastrada copiada
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Na Matriz Curricular, em Consulta, no grid clicar em editar  
    Na Matriz Curricular, em Nome da Matriz Curricular Copia, digitar "FUNDAMENTAL 1º ANOAUTOMACAO - EDIÇÃO"   
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso!"
    Clicar em OK no Modal
    Visualizar a mensagem: "Nenhum registro foi encontrado."
    Clicar em OK no Modal

    Clicar em Limpar 
    Na Matriz Currilar, em Consulta, pesquisar a Matriz Curricular cadastrada editada "FUNDAMENTAL 1º ANOAUTOMACAO - EDIÇÃO" 
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Na Matriz Curricular, em Consulta, no grid clicar em excluir 
    Visualizar a mensagem: "Confirma a exclusão do registro?"
    Clicar em Sim no Modal 


Cenário 07: Funcionalidade Matriz Curricular Fundamental 06º Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "FUNDAMENTAL 6º ANO AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Na Matriz Curricular, em Curso, selecionar "Intermediário (6º e 7º ano)"
    Na Matriz Curricular, em Ciclo, selecionar "6º Ano"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Sim"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0 A 100"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F."    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "15"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "15"
    Na Matriz Curricular, em Descrição Aprovado, digitar "Aprovado"
    Na Matriz Curricular, em Descrição Reprovado, digitar "Reprovado"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "40"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 
    
    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA PORTUGUESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "4"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ARTE"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "2"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "3"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA INGLESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "4"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "5"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS DA NATUREZA, MATEMÁTICA E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "CIÊNCIAS"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "6"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "HISTÓRIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar       

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "GEOGRAFIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar     


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal


Cenário 08: Funcionalidade Matriz Curricular Infantil Pre Escola - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "EDUCAÇÃO INFANTIL - PRÉ ESCOLA - 2º PERIODO - AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Educação Infantil"
    Na Matriz Curricular, em Curso, selecionar "Pré-Escola"
    Na Matriz Curricular, em Ciclo, selecionar "2º Período"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Não"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "Questionário Avaliativo"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F"    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "0"
    Na Matriz Curricular, em Descrição Aprovado, digitar "EM PROC, DE DESENVOL."
    Na Matriz Curricular, em Descrição Reprovado, digitar "REPROVADO"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "40"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 
    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CAMPOS DE EXPERIÊNCIA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "CAMPOS DE EXPERIÊNCIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "10"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação dos Campos de Experiências, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Individual"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "2"
    Na Matriz Curricular, em Aulas Semanais, digitar "10"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação dos Campos de Experiências, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Individual"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "3"
    Na Matriz Curricular, em Aulas Semanais, digitar "10"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação dos Campos de Experiências, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em campos de Experiência, clicar em ações "Questionários Avaliativo"
    Na Matriz Curricular, em código, digitar "0001"
    Na Matriz Curricular, em Pergunta inserir "O EU, O OUTRO E O NÓS"
    Na Matriz Curricular, em Tipo, digitar "Agrupador"
    Clicar em Salvar
    Na Matriz Curricular, em código, digitar "0002"
    Na Matriz Curricular, em Pergunta inserir "ATRAVÉS DAS ATIVIDADES REALIZADAS PELAS CRIANÇAS, FORAM ALCANÇADOS OS OBJETIVOS PROPOSTOS NESTE CAMPO DE EXPERIÊNCIA?"
    Na Matriz Curricular, em Tipo, digitar "Tabela"
    Na Matriz Curricular, em Questionário, selecionar "EDUCAÇÃO INFANTIL"
    Clicar em Salvar
    Na Matriz Curricular, em código, digitar "0003"
    Na Matriz Curricular, em Pergunta inserir "DEMONSTRA AUTOCONFIANÇA POR MEIO DE SUAS ATITUDES, SENTIMENTOS, EXPRESSÕES, REALIZANDO REGISTROS POR MEIO DE DESENHOS DE AUTORRETRATO?"
    Na Matriz Curricular, em Tipo, digitar "Tabela"
    Na Matriz Curricular, em Questionário, selecionar "EDUCAÇÃO INFANTIL"
    Clicar em Salvar
    Clicar em Voltar

    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal

Cenário 09: Funcionalidade Matriz Curricular EJA 1º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE (2º ANO) AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Na Matriz Curricular, em Curso, selecionar "Ensino Fundamental I"
    Na Matriz Curricular, em Ciclo, selecionar "2º Ano"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Não"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0 A 100"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F"    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "60"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "60"
    Na Matriz Curricular, em Descrição Aprovado, digitar "EM CONTINUIDADE"
    Na Matriz Curricular, em Descrição Reprovado, digitar "REPROVADO"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "20"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 

     Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA PORTUGUESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "4"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ARTE"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "2"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "3"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA INGLESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "4"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "5"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS DA NATUREZA, MATEMÁTICA E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "CIÊNCIAS"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "6"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "HISTÓRIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar       

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "GEOGRAFIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar     


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal


Cenário 10: Funcionalidade Matriz Curricular EJA 2º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE (2º ANO) AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Na Matriz Curricular, em Curso, selecionar "Ensino Fundamental I"
    Na Matriz Curricular, em Ciclo, selecionar "2º Ano"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Não"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0 A 100"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F"    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "60"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "60"
    Na Matriz Curricular, em Descrição Aprovado, digitar "EM CONTINUIDADE"
    Na Matriz Curricular, em Descrição Reprovado, digitar "REPROVADO"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "20"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 

     Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA PORTUGUESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "4"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar    

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ARTE"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "2"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "3"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "LÍNGUA INGLESA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "4"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "MATEMÁTICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "5"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar   

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS DA NATUREZA, MATEMÁTICA E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "CIÊNCIAS"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "6"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "HISTÓRIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar       

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "GEOGRAFIA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "2"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar     


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "1"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO SÓCIOEMOCIONAL"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "7"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento Físico - Corporal"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO FÍSICA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "8"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "CIÊNCIAS HUMANAS E SUAS TECNOLOGIAS"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "ENSINO RELIGIOSO"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "9"
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 

    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal


Cenário 11: Funcionalidade Matriz Curricular Atendimento Educacional Especializado - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma Matriz na Secretaria
    [Tags]             Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente        
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "ATENDIMENTO EDUCACIONAL ESPECIALIZADO AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"
    Na Matriz Curricular, em Curso, selecionar Atendimento Educacional Especializado
    Na Matriz Curricular, em Ciclo, selecionar Atendimento Educacional Especializado
    Na Matriz Curricular, em Progressão Parcial, selecionar "Não"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Não"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0 A 100"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F"    
    Na Matriz Curricular, em Comp. x Retenção, digitar "0"
    Na Matriz Curricular, em Conceito Mínimo, digitar "60"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "60"
    Na Matriz Curricular, em Descrição Aprovado, digitar "EM CONTINUIDADE"
    Na Matriz Curricular, em Descrição Reprovado, digitar "REPROVADO"
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Falta"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "20"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Verde, digitar "90%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Amarelo, digitar "80%"
    Na Matriz Curricular, em Faixas Para Alertas e Cores - Vermelho, digitar "75%"
    Na Matriz Curricular, em Quantidade de dias não comparecimento, digitar "0"
    Na Matriz Curricular, em Quantidade de dias abandono, digitar "0"
    Na Matriz Curricular, em Quantidade de dias para lançamento de frequência retroativo, digitar "300"
    Na Matriz Curricular, em Relatórios Pedagógicos, em Modelo Ata Final, selecionar "ATA DE RESULTADOS FINAIS MODELO 14 (RIBEIRÃO DAS NEVES)"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Frequência" clicar no "Checkbox" 
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Questionários" clicar no "Checkbox" 


    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Frequência Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "EDUCAÇÃO ESPECIAL INCLUSIVA"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "EDUCAÇÃO INCLUSIVA"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Ordem, digitar "1"
    Na Matriz Curricular, em Aulas Semanais, digitar "30"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "Igual a Matriz"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Clicar em Adicionar 


    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal


Cenário 12: Funcionalidade Configurar Avaliação Fundamental 01º Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, da Avaliação
    ...                para a Matriz curricular
    [Tags]             Avaliação Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Em Etapa/Modalidade selecionar "Ensino Fundamental"     
    Clicar em Pesquisar  
    Na Matriz Curricular, em Consulta, no grid clicar em Cadastrar Avaliações para a Matriz "FUNDAMENTAL 1º ANO AUTOMACAO"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Nota (Unidade Letiva), inserir "(@AD + @AI + @AB)"
    Em Cadastrar Avaliações, em Utiliza cálculo matemático para média das unidades letivas?, slecionar "Sim"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Fechamento Final, inserir "(@1B+@2B+@3B+@4B)/@@RFSM"
    Em Cadastrar Avaliações, em Permite recuperação final para alunos acima ou dentro da média mínima?, inserir "Não"
    Em Cadastrar Avaliações, em Quantidade de reprovações máximas para realizar a recuperação final, inserir "9"

    Em Cadastrar Avaliações, clicar em Salvar Fórmulas 
    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ATIVIDADES DESENVOLVIDAS"
    Em Cadastrar Avaliações, em Sigla, iserir "AD"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "15"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO INTERMEDIÁRIA"
    Em Cadastrar Avaliações, em Sigla, iserir "AI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "4"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO BIMESTRAL"
    Em Cadastrar Avaliações, em Sigla, iserir "AB"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "6"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO PERIÓDICA"
    Em Cadastrar Avaliações, em Sigla, iserir "RP"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "15"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal


    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO DE FINAL DA UNIDADE LETIVA"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO FINAL"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ESTUDOS INDEPENDENTES"
    Em Cadastrar Avaliações, em Sigla, iserir "EI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "60"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal


Cenário 13: Funcionalidade Configurar Avaliação Fundamental 06º Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, da Avaliação
    ...                para a Matriz curricular
    [Tags]             Avaliação Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Em Etapa/Modalidade selecionar "Ensino Fundamental"     
    Clicar em Pesquisar  
    Na Matriz Curricular, em Consulta, no grid clicar em Cadastrar Avaliações para a Matriz "FUNDAMENTAL 6º ANO AUTOMACAO"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Nota (Unidade Letiva), inserir "(@AD + @AI + @AB)"
    Em Cadastrar Avaliações, em Utiliza cálculo matemático para média das unidades letivas?, slecionar "Sim"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Fechamento Final, inserir "(@1B+@2B+@3B+@4B)/@@RFSM"
    Em Cadastrar Avaliações, em Permite recuperação final para alunos acima ou dentro da média mínima?, inserir "Não"
    Em Cadastrar Avaliações, em Quantidade de reprovações máximas para realizar a recuperação final, inserir "9"

    Em Cadastrar Avaliações, clicar em Salvar Fórmulas 
    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ATIVIDADES DESENVOLVIDAS"
    Em Cadastrar Avaliações, em Sigla, iserir "AD"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "15"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO INTERMEDIÁRIA"
    Em Cadastrar Avaliações, em Sigla, iserir "AI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "4"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO BIMESTRAL"
    Em Cadastrar Avaliações, em Sigla, iserir "AB"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "6"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO PERIÓDICA"
    Em Cadastrar Avaliações, em Sigla, iserir "RP"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "15"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Bimestre"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "3º Bimestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal


    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO DE FINAL DA UNIDADE LETIVA"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO FINAL"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ESTUDOS INDEPENDENTES"
    Em Cadastrar Avaliações, em Sigla, iserir "EI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "60"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "4º Bimestre"   
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal


Cenário 14: Funcionalidade Configurar Avaliação Eja 01º Semestre 02ª Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, da Avaliação
    ...                para a Matriz curricular
    [Tags]             Avaliação Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Em Etapa/Modalidade selecionar "Educação de Jovens e Adultos 1º Semestre"     
    Clicar em Pesquisar  
    Na Matriz Curricular, em Consulta, no grid clicar em Cadastrar Avaliações para a Matriz "EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE (2º ANO) AUTOMACAO"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Nota (Unidade Letiva), inserir "(@AD + @AI + @AS)"
    Em Cadastrar Avaliações, em Utiliza cálculo matemático para média das unidades letivas?, slecionar "Sim"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Fechamento Final, inserir "(@1S)/@@RFSM"
    Em Cadastrar Avaliações, em Permite recuperação final para alunos acima ou dentro da média mínima?, inserir "Não"
    Em Cadastrar Avaliações, em Quantidade de reprovações máximas para realizar a recuperação final, inserir "9"

    Em Cadastrar Avaliações, clicar em Salvar Fórmulas 
    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ATIVIDADES DESENVOLVIDAS"
    Em Cadastrar Avaliações, em Sigla, iserir "AD"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "60"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO INTERMEDIÁRIA"
    Em Cadastrar Avaliações, em Sigla, iserir "AI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "20"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO SEMESTRAL"
    Em Cadastrar Avaliações, em Sigla, iserir "AS"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "20"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO FINAL"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "1º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal
 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

Cenário 15: Funcionalidade Configurar Avaliação Eja 02º Semestre 02ª Ano - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, da Avaliação
    ...                para a Matriz curricular
    [Tags]             Avaliação Matriz Curricular - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Em Etapa/Modalidade selecionar "Educação de Jovens e Adultos 2º Semestre"     
    Clicar em Pesquisar  
    Na Matriz Curricular, em Consulta, no grid clicar em Cadastrar Avaliações para a Matriz "EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE (2º ANO) AUTOMACAO"
    Em Cadastrar Avaliações, em Fórmula de Cálculo da Nota (Unidade Letiva), inserir "(@AD + @AI + @AS)"
    Em Cadastrar Avaliações, em Utiliza cálculo matemático para média das unidades letivas?, slecionar "Sim"
    Em Cadastrar Avaliações, em Permite recuperação final para alunos acima ou dentro da média mínima?, inserir "Não"
    Em Cadastrar Avaliações, em Quantidade de reprovações máximas para realizar a recuperação final, inserir "0"

    Em Cadastrar Avaliações, clicar em Salvar Fórmulas 
    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "ATIVIDADES DESENVOLVIDAS"
    Em Cadastrar Avaliações, em Sigla, iserir "AD"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "60"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO INTERMEDIÁRIA"
    Em Cadastrar Avaliações, em Sigla, iserir "AI"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "20"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "AVALIAÇÃO SEMESTRAL"
    Em Cadastrar Avaliações, em Sigla, iserir "AS"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "20"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Avaliação Individual"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

    Em Cadastrar Avaliações, clicar em Nova Avaliação 
    Em Cadastrar Avaliações, em Nome da Avaliação, iserir "RECUPERAÇÃO FINAL"
    Em Cadastrar Avaliações, em Sigla, iserir "RF"
    Em Cadastrar Avaliações, em Nota Máxima, inserir "100"
    Em Cadastrar Avaliações, em Peso, inserir "1"
    Em Cadastrar Avaliações, em Incremento, inserir "1"
    Em Cadastrar Avaliações, em Tipo, selecionar "Recuperação de Final de Unidade Letiva"
    Em Cadastrar Avaliações, em Unidade Letiva Destino da Avaliação, selecionar "2º Semestre" 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal
 
    Clicar em Salvar
    Visualizar a mensagem: "Avaliação Cadastrada com sucesso."
    Clicar em OK no Modal

Cenário 16: Funcionalidade Vincular Matriz a Escola - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Pessoa - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Vincular Matriz Curricular a Escola" 
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em FUNDAMENTAL 1º ANO AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal

    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em FUNDAMENTAL 6º ANO AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal

    Em Etapa/Modalidade selecionar "Educação Infantil"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO INFANTIL - PRÉ ESCOLA - 2º PERIODO - AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal

    Em Etapa/Modalidade selecionar "Educação de Jovens e Adultos 1º Semestre"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO DE JOVENS E ADULTOS 1º SEMESTRE (2º ANO) AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal


    Em Etapa/Modalidade selecionar "Educação de Jovens e Adultos 2º Semestre"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EDUCAÇÃO DE JOVENS E ADULTOS 2º SEMESTRE (2º ANO) AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal

    Em Etapa/Modalidade selecionar "Atendimento Educacional Especializado"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em ATENDIMENTO EDUCACIONAL ESPECIALIZADO AUTOMACAO
    Clicar no CheckBox Todos 
    Clicar em Vincular
    Visualizar a mensagem: "Escolas vinculadas com sucesso!"
    Clicar em OK no Modal


Cenário 17: Funcionalidade Gerir Lançamentos Infantil - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Gerir Lançamentos - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano corrente
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, em 1 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, clicar em Ações e Editar
    Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    Clicar em Salvar Alterações
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, clicar em Ações e Excluir    
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, em 1 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Bimestre"
    Em Gerir Lançamentos, em 2 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "3º Bimestre"
    Em Gerir Lançamentos, em 3 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "4º Bimestre"
    Em Gerir Lançamentos, em 4 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 4 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal


Cenário 18: Funcionalidade Gerir Lançamentos Fundamental - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Gerir Lançamentos - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano corrente
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, em 1 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Ensino Fundamental, clicar em Ações e Editar
    Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    Clicar em Salvar Alterações
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, Ensino Fundamental, clicar em Ações e Excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Em Gerir Lançamentos, em 1 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Bimestre"
    Em Gerir Lançamentos, em 2 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "3º Bimestre"
    Em Gerir Lançamentos, em 3 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 3 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "4º Bimestre"
    Em Gerir Lançamentos, em 4 Bimestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 4 Bimestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 4 Bimestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

Cenário 19: Funcionalidade Gerir Lançamentos EJA - 1º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Gerir Lançamentos - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano corrente
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em 1 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em EJA 1º Semestre, clicar em Ações e Editar
    Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    Clicar em Salvar Alterações
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em EJA 1º Semestre, clicar em Ações e Excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em 1 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

Cenário 20: Funcionalidade Gerir Lançamentos EJA - 2º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Gerir Lançamentos - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano corrente
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Semestre"
    Em Gerir Lançamentos, em 2 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 2 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em EJA 2º Semestre, clicar em Ações e Editar    
    Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    Clicar em Salvar Alterações
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Semestre"
    Em Gerir Lançamentos, em EJA 2º Semestre, clicar em Ações e Excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Semestre"
    Em Gerir Lançamentos, em 2 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 2 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

Cenário 21: Funcionalidade Gerir Atendimento Educacional Especializado - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Gerir Lançamentos - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano corrente
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em 1 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Atendimento Educacional Especializado, clicar em Ações e Editar    
    Em Gerir Lançamentos, alterar as datas iniciais para uma data do ano letivo corrente
    Em Gerir Lançamentos, alterar as datas finais para uma data do ano letivo corrente
    Clicar em Salvar Alterações
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em Atendimento Educacional Especializado, clicar em Ações e Excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Semestre"
    Em Gerir Lançamentos, em 1 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 1 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 1 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "2º Semestre"
    Em Gerir Lançamentos, em 2 Semestre, em Inicio Unidade Letiva, inserir uma data do ano letivo corrente    
    Em Gerir Lançamentos, em 2 Semestre, em Fim Unidade Letiva, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Avaliações Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais De, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Período das Notas/Conceitos Finais Até, inserir uma data do ano letivo corrente
    Em Gerir Lançamentos, em 2 Semestre, em Data Base Idade Matrícula, inserir uma data do ano letivo corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

Cenário 22: Funcionalidade Tipo de Atividade - Calendario - Secretaria
    [Documentation]    Esse teste verifica se é possível criar um Tipo de Atividade que 
    ...                é utilizado pelo calendário 
    [Tags]             Tipo de Atividade - Calendario - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Tipo de Atividade"
    Clicar em Cadastrar
    Em Tipo de Atividade, Em descrição, digitar a descrição "Avaliação da Unidade Escolar Automação Qa"    
    Em Tipo de Atividade, Em cor, selecionar "CINZA CLARO"                       
    Em Tipo de Atividade, Em dia letivo, selecionar "Não" 
    Em Tipo de Atividade, Selecionar a Modalidade Atendimento Educacional Especializado            
    Em Tipo de Atividade, Selecionar a Modalidade Atividade Complementar
    Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 1º Semestre  
    Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 2º Semestre
    Em Tipo de Atividade, Selecionar a Modalidade Educação Infantil 
    Em Tipo de Atividade, Selecionar a Modalidade Ensino Fundamental 
    Em Tipo de Atividade, Selecionar a Modalidade Ensino Técnico Modular 1º Semestre    
    Em Tipo de Atividade, Em Quantidade Mínima inserir "10"           
    Em Tipo de Atividade, Em liberado para a escola, Selecionar "Não"
    Clicar em Salvar 
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Em Tipo de Atividade, Em Consulta, Em descrição, inserir o Tipo de Atividade Cadastrada     
    Clicar em Pesquisar    
    Em Tipo de Atividade, Clicar em Ações e Editar
    Em Tipo de Atividade, Em Editar, digitar a descrição "Avaliação da Unidade Escolar Automação Editado Qa"     
    Em Tipo de Atividade, Em cor, selecionar "CINZA CLARO"                         
    Em Tipo de Atividade, Em dia letivo, selecionar "Sim"
    Em Editar Tipo de Atividade, Remover a Modalidade Atendimento Educacional Especializado     
    Em Tipo de Atividade, Em Quantidade Mínima inserir "10"  
    Em Editar Tipo de Atividade, Em liberado para a escola, Selecionar "Sim"
    Clicar em Salvar 
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

    Em Editar Tipo de Atividade, no campo Descrição, inserir a Atividade Editada     
    Clicar em Pesquisar
    Em Tipo de Atividade, Clicar em Ações e Excluir    
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Tipo de Atividade, Em descrição, digitar a descrição "Avaliação da Unidade Escolar Automação Qa"
    Em Tipo de Atividade, Em cor, selecionar "CINZA CLARO"                       
    Em Tipo de Atividade, Em dia letivo, selecionar "Não"    
    Em Tipo de Atividade, Selecionar a Modalidade Atendimento Educacional Especializado            
    Em Tipo de Atividade, Selecionar a Modalidade Atividade Complementar
    Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 1º Semestre  
    Em Tipo de Atividade, Selecionar a Modalidade Educação de Jovens e Adultos 2º Semestre
    Em Tipo de Atividade, Selecionar a Modalidade Educação Infantil 
    Em Tipo de Atividade, Selecionar a Modalidade Ensino Fundamental 
    Em Tipo de Atividade, Selecionar a Modalidade Ensino Técnico Modular 1º Semestre 
    Em Tipo de Atividade, Em Quantidade Mínima inserir "0"       
    Em Tipo de Atividade, Em liberado para a escola, Selecionar "Não"
    Clicar em Salvar 
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal 

Cenário 23: Funcionalidade Calendário Fundamental - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos    
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "FÉRIAS ESCOLARES"    
    Em Calendario Escolar, no campo Descrição, informar "Férias Escolar Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Editar
    Na consulta do Calendário, no campo Início da Atividade, informar uma data do ano letivo corrente    
    Na consulta do Calendário, no campo Fim da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"
    Na consulta do Calendário, no campo Tipo de Atividade, selecionar a opção "RECESSO"    
    Na consulta do Calendário, no campo Descrição, informar: EDIÇÃO DE CALENDÁRIO #AUTOMAÇÃO
    Clicar em Inserir
    Clicar em Salvar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Excluir    
    Clicar em Sim no Modal
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos    
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "FÉRIAS ESCOLARES"    
    Em Calendario Escolar, no campo Descrição, informar "Férias Escolar Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal

Cenário 24: Funcionalidade Calendário Infantil - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO OFICIAL INFANTIL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"      
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação Infantil"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"  
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar as opções "INTEGRAL/ MANHÃ/ TARDE" 
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "FÉRIAS ESCOLARES"    
    Em Calendario Escolar, no campo Descrição, informar "Férias Escolar Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal

Cenário 25: Funcionalidade Calendário Eja 1º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [MANHÃ / TARDE / NOITE]"   
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos     
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "FÉRIAS ESCOLAR"    
    Em Calendario Escolar, no campo Descrição, informar "Férias Escolar Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal
Cenário 26: Funcionalidade Calendário Eja 2º Semestre - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [MANHÃ / TARDE / NOITE]"   
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos     
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "RECESSO"    
    Em Calendario Escolar, no campo Descrição, informar "Recesso Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal
Cenário 27: Funcionalidade Calendário Atendimento Educacional Especializado - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo corrente    
    Em Calendario Escolar, clicar no botão Calcular Dias    
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO ESCOLAR ATENDIMENTO EDUCACIONAL ESPECIALIZADO #AUTOMAÇÃO [MANHÃ/ TARDE/ NOITE]"      
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "Determinação Municipal #AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "ESCOLA"
    Em Calendario Escolar, no campo Selecione o(s) Período(s) do Calendário, selecionar todos os períodos    
    Em Calendario Escolar, no campo Resolução, informar "Decreto Municipal"    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente            
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "FÉRIAS ESCOLAR"    
    Em Calendario Escolar, no campo Descrição, informar "Férias Escolar Automação"
    Clicar em Inserir  
    Clicar em Salvar
    Clicar em OK no Modal

Cenário 28: Funcionalidade Calendário - Vincular Calendários nas Escolas Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Calendário - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"    
    Clicar no CheckBox Todos   
    Clicar em Vincular
    Clicar em OK no Modal
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação Infantil"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO OFICIAL INFANTIL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"      
    Clicar em Pesquisar
    Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"    
    Clicar no CheckBox Todos   
    Clicar em Vincular
    Clicar em OK no Modal
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"    
    Clicar no CheckBox Todos   
    Clicar em Vincular
    Clicar em OK no Modal
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"    
    Clicar no CheckBox Todos   
    Clicar em Vincular
    Clicar em OK no Modal
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR ATENDIMENTO EDUCACIONAL ESPECIALIZADO #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Na consulta do Calendario Escolar, clicar no botão "Vincular Escola"    
    Clicar no CheckBox Todos   
    Clicar em Vincular
    Clicar em OK no Modal
    Clicar em Voltar

Cenário 29: Funcionalidade Calendário Finalizar - Escola
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                finalização de um calendário na Escola
    [Tags]             Calendário - Escola | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão Escolar"
    Entrar na Funcionalidade "Calendário Escolar"
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Editar
    Clicar em Salvar
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Finalizar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação Infantil"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO OFICIAL INFANTIL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"
    Clicar em Pesquisar
    Clicar em Editar
    Clicar em Salvar
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"  
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação Infantil"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO OFICIAL INFANTIL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"      
    Clicar em Pesquisar
    Clicar em Finalizar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"
    Clicar em Pesquisar
    Clicar em Editar
    Clicar em Salvar
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"  
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Finalizar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"
    Clicar em Pesquisar
    Clicar em Editar
    Clicar em Salvar
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"  
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR DE EDUCAÇÃO DE JOVENS E ADULTOS #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Finalizar
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR ATENDIMENTO EDUCACIONAL ESPECIALIZADO #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Editar
    Clicar em Salvar
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Na consulta do Calendario Escolar, no campo Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"     
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Na consulta do Calendario Escolar, no campo Calendário, selecionar a opção "CALENDÁRIO ESCOLAR ATENDIMENTO EDUCACIONAL ESPECIALIZADO #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE / NOITE]"      
    Clicar em Pesquisar
    Clicar em Finalizar
    Clicar em OK no Modal

Cenário 30: Funcionalidade Gestão de Calendário Escolar Validação - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar a validação e
    ...                visualização do histórico de devoluções
    [Tags]             Gestão de Calendário Escolar Validação - Secretaria | Fluxo Positivo
    Acessar o ambiente "https://ribeiraodasneveshomolog.gier.com.br/"
    Entrar com as credenciais "08888481613" e "Ron170297"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Gestão de Calendário Escolar Validação"
    Em Ano Letivo, selecionar o ano corrente
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Aguardando Validação"      
    Clicar em Pesquisar
    Em Gestão de Calendário Escolar Validação, clicar em Ações e Visualizar
    Em Calendário Escolar, clicar em Validar
    Visualizar a mensagem: "Calendário validado com sucesso."
    Clicar em OK no Modal
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Validado"      
    Clicar em Pesquisar
    Em Gestão de Calendário Escolar Validação, clicar em Ações e Histórico de Devoluções
    Verificar se aparece o texto "Histórico de Devoluções"
    Em Histórico de Devoluções, clicar em ok no modal

    Em Ano Letivo, selecionar o ano corrente
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Educação Infantil"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Aguardando Validação"      
    Clicar em Pesquisar
    Em Calendário Escolar, em Educação Infantil, clicar em Ações e Visualizar
    Em Calendário Escolar, clicar em Validar
    Visualizar a mensagem: "Calendário validado com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 1º Semestre"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Aguardando Validação"      
    Clicar em Pesquisar
    Em Gestão de Calendário Escolar Validação, em Educação de Jovens e Adultos, clicar em Ações e Visualizar
    Em Calendário Escolar, clicar em Validar
    Visualizar a mensagem: "Calendário validado com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Educação de Jovens e Adultos 2º Semestre"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Aguardando Validação"      
    Clicar em Pesquisar
    Em Gestão de Calendário Escolar Validação, em Educação de Jovens e Adultos, clicar em Ações e Visualizar
    Em Calendário Escolar, clicar em Validar
    Visualizar a mensagem: "Calendário validado com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Gestão de Calendário Escolar Validação, no campo Etapa/Modalidade, selecionar "Atendimento Educacional Especializado"     
    Em Gestão de Calendário Escolar Validação, no campo Tipo de Estabelecimento, selecionar a opção "Todos"    
    Em Gestão de Calendário Escolar Validação, no campo Situação, selecionar a opção "Aguardando Validação"      
    Clicar em Pesquisar
    Em Gestão de Calendário Escolar Validação, em Atendimento Educacional Especializado, clicar em Ações e Visualizar
    Em Calendário Escolar, clicar em Validar
    Visualizar a mensagem: "Calendário validado com sucesso."
    Clicar em OK no Modal

Cenário 31: Funcionalidade Pessoa – Escola
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na escola
    [Tags]             Pessoa - Escola | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789" 
    Verificar se aparece o texto "Estrutura"
    Pesquisar "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Pessoa"
    Clicar em Cadastrar
    Verificar se aparece o texto "Cadastrar Pessoa"
    Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Cadastro Automação"
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Masculino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "24/04/1993"
    Clicar no checkbox Pessoa não possui correio eletrônico
    Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "MG"
    Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "RIBEIRAO DAS NEVES"
    No campo CPF, inserir um CPF válido
    Em Cadastro de Pessoa, no campo Possui Defifiência?, selecionar "Sim"
    Em Cadastro de Pessoa, no campo Selecionar a Deficiência, selecionar "Baixa Visão"
    Em Cadastro de Pessoa, no campo Anexar Laudo, selecionar o arquivo 
    Em Cadastro de Pessoa, no campo Anexar Laudo, clicar em Inserir
    Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Preta"
    Em Cadastro de Pessoa, no campo CEP, inserir o CEP "49001-000"
    Em Cadastro de Pessoa, no campo Número, inserir o número "90"
    Em Cadastro de Pessoa, no campo Zona, selecionar "Urbana"
    Em Cadastro de Pessoa, no campo Localização difereciada, clicar em "Área de Assentamento"
    Clicar em Incluir
    Em Cadastro de Pessoa, em Contatos, em tipo, selecionar "Celular"
    Em Cadastro de Pessoa, em DDD, inserir "31"
    Em Cadastro de Pessoa, em Telefone, campo Zona, inserir "999826168"
    Clicar em Adicionar Numero


    Clicar em Salvar
    Clicar em Não no Modal
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Clicar no botão "Editar"
    Em Editar Pessoa, no campo Nome, inserir o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Em Editar Pessoa, no campo Data de Nascimento, inserir a data "01/01/1993"
    Clicar em Salvar
    Clicar em OK no Modal
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Verificar se no grid é exibido o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Verificar se no grid é exibido a Data de Nascimento "01/01/1993"
    Clicar no botão "Ações"
    Clicar no botão "Visualizar"    
    Verificar se aparece o texto "Visualizar Pessoa"
    Verificar se é exibido o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Verificar se é exibido a data de nascimento "01/01/1993"
    Clicar em Voltar
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Clicar no botão "Desativar"
    Clicar em OK no Modal
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Em consulta de Pessoa, em situação, selecionar "Inativo"
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Em Consulta de Pessoa, verificar se o botão ativar esta habilitado    

Cenário 32: Funcionalidade Pessoa – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Pessoa - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789" 
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Pessoas"
    Entrar na funcionalidade "Pessoa"
    Clicar em Cadastrar
    Verificar se aparece o texto "Cadastrar Pessoa"
    Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Cadastro Automação"
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Masculino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "24/04/1993"
    Clicar no checkbox Pessoa não possui correio eletrônico
    Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "MG"
    Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "RIBEIRAO DAS NEVES"
    No campo CPF, inserir um CPF válido
    Em Cadastro de Pessoa, no campo Possui Defifiência?, selecionar "Sim"
    Em Cadastro de Pessoa, no campo Selecionar a Deficiência, selecionar "Baixa Visão"
    Em Cadastro de Pessoa, no campo Anexar Laudo, selecionar o arquivo 
    Em Cadastro de Pessoa, no campo Anexar Laudo, clicar em Inserir
    Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Preta"
    Em Cadastro de Pessoa, no campo CEP, inserir o CEP "49001-000"
    Em Cadastro de Pessoa, no campo Número, inserir o número "90"
    Em Cadastro de Pessoa, no campo Zona, selecionar "Urbana"
    Em Cadastro de Pessoa, no campo Localização difereciada, clicar em "Área de Assentamento"
    Clicar em Incluir
    Em Cadastro de Pessoa, em Contatos, em tipo, selecionar "Celular"
    Em Cadastro de Pessoa, em DDD, inserir "31"
    Em Cadastro de Pessoa, em Telefone, campo Zona, inserir "999826168"
    Clicar em Adicionar Numero


    Clicar em Salvar
    Clicar em Não no Modal
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Clicar no botão "Editar"
    Em Editar Pessoa, no campo Nome, inserir o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Em Editar Pessoa, no campo Data de Nascimento, inserir a data "01/01/1993"
    Clicar em Salvar
    Clicar em OK no Modal
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Verificar se no grid é exibido o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Verificar se no grid é exibido a Data de Nascimento "01/01/1993"
    Clicar no botão "Ações"
    Clicar no botão "Visualizar"    
    Verificar se aparece o texto "Visualizar Pessoa"
    Verificar se é exibido o nome "TESTE CADASTRO AUTOMACAO EDITADO"
    Verificar se é exibido a data de nascimento "01/01/1993"
    Clicar em Voltar
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Clicar no botão "Desativar"
    Clicar em OK no Modal
    Clicar em Limpar
    Em Consulta de Pessoa, em Tipo de Pesquisa, selecionar "CPF"
    Em Consulta de Pessoa, inserir o CPF cadastrado
    Em consulta de Pessoa, em situação, selecionar "Inativo"
    Clicar em Pesquisar
    Clicar no botão "Ações"
    Em Consulta de Pessoa, verificar se o botão ativar esta habilitado    


Cenário 33: Funcionalidade Configuração de Registro de Aula - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de uma Configuração de Registro de Aula 
    [Tags]             Configuração de Registro de Aula | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789" 
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Pedagógico"
    Entrar na Funcionalidade "Configuração de Registro de Aula"
    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Educação Infantil"
    Clicar em Pesquisar 
    Em Configuração de Registro de Aula, no Grid de consulta da Educação Infantil, clicar em ações e excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"    
    Clicar em Pesquisar 
    Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal    

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "DATA DA AULA, CICLO, COMPONENTE CURRICULAR, UNIDADE TEM?TICA, OBJETOS DE CONHECIMENTO, HABILIDADES, DESCRI??O DAS ATIVIDADES"
    Clicar em Salvar
    Visualizar a mensagem: "OS DADOS FORAM SALVOS COM SUCESSO"
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Clicar em Pesquisar 
    Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e editar
    Em Configuração de Registro de Aula, em Campos Configuráveis, selecionar o chek box visualizar 
    Clicar em Salvar 
    Visualizar a mensagem: "OS DADOS FORAM SALVOS COM SUCESSO"
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Clicar em Pesquisar 
    Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e visualizar modelo
    Clicar em Fechar
    Visualizar a mensagem: "Deseja realmente fechar a tela? As informações que não foram salvas serão perdidas."
    Clicar em Sim no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Clicar em Pesquisar 
    Em Configuração de Registro de Aula, no Grid de consulta do Ensino Fundamental, clicar em ações e excluir 
    Clicar em Sim no Modal
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "DATA DA AULA, CICLO, COMPONENTE CURRICULAR, UNIDADE TEM?TICA, OBJETOS DE CONHECIMENTO, HABILIDADES, DESCRI??O DAS ATIVIDADES"
    Clicar em Salvar
    Visualizar a mensagem: "OS DADOS FORAM SALVOS COM SUCESSO"
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Educação Infantil"
    Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "DATA DA AULA, CICLO, COMPONENTE CURRICULAR, OBJETO DE APRENDIZAGEM E DESENVOLVIMENTO, CAMPO DE EXPERI?NCIA, DESCRI??O DAS ATIVIDADES"
    Clicar em Salvar
    Visualizar a mensagem: "OS DADOS FORAM SALVOS COM SUCESSO"
    Clicar em OK no Modal

Cenário 34: Funcionalidade Tipo de Grade - Secretaria
    [Documentation]    Esse teste verifica se é possível Cadastrar
    ...                Editar, Visualizar e Excluir um Tipo de Grade    
    [Tags]             Tipo de Grade - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Tipos de Grade de Aula"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Tipo de Grade, em Sigla, digitar "ARA"
    Em Tipo de Grade, em Descrição, digitar "Aula Regular Automação"
    Em Tipo de Grade, em Tipo de Horário, selecionar "Aula"
    Clicar em Salvar    
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Clicar em Pesquisar    
    Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Editar  
    Em Tipo de Grade, em Sigla, digitar "ARA2"  
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Clicar em Pesquisar    
    Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Visualizar
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Clicar em Pesquisar    
    Em Tipo de Grade, em Consulta visualizar a o tipo de Grade Aula Regular Automação, clicar na ação Excluir
    Clicar em Sim no Modal
    Visualizar a mensagem: "Registro excluído com sucesso"
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Tipo de Grade, em Sigla, digitar "ARA"
    Em Tipo de Grade, em Descrição, digitar "Aula Regular Automação"
    Em Tipo de Grade, em Tipo de Horário, selecionar "Aula"
    Clicar em Salvar    
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Em Tipo de Grade, em Sigla, digitar "INA"
    Em Tipo de Grade, em Descrição, digitar "INTERVALO Automação"
    Em Tipo de Grade, em Tipo de Horário, selecionar "Intervalo"
    Clicar em Salvar    
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal   
Cenário 35: Funcionalidade Grade de Aula - Escola
    [Documentation]    Esse teste verifica se é possivel realizar o 
    ...                Cadastro, ediçõ, visualização e exclusã de Grade de Aula 
    [Tags]             Grade de Aula | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Grade de Aula"
    Clicar em Cadastrar  
    Em Ano Letivo, selecionar o ano corrente    
    Em Grade de Aula, Em Descrição, inserir "MANHÃ AUTOMAÇÃO"    
    Em Grade de Aula , Em Período, selecionar "MANHÃ"
    Em Grade de Aula, Em Horário Inicial, inserir "07:00"
    Em Grade de Aula, Em Horário Final, inserir "11:40"
    Em Grade de Aula, Em Formato, selecionar "Grade Semanal"
    Em Grade de Aula, Em Tipo, selecionar "AULA REGULAR"
    Em Grade de Aula, Em Hora, inserir "07:00"
    Em Grade de Aula, Em Duração em Minutos, inserir "60"
    Clicar em Adicionar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Pesquisar
    Em Grade de Aula, em consulta da Grade, clicar na ação Editar 
    Em Grade de Aula , Em Período, selecionar "TARDE"
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

    Clicar em Pesquisar
    Em Grade de Aula, em consulta da Grade, clicar na ação Visualizar
    Clicar em Voltar

    Clicar em Pesquisar
    Em Grade de Aula, em consulta da Grade, clicar na ação Excluir
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Visualizar a mensagem: "Registro excluído com sucesso"
    Clicar em OK no Modal

    Clicar em Cadastrar  
    Em Ano Letivo, selecionar o ano corrente    
    Em Grade de Aula, Em Descrição, inserir "MANHÃ AUTOMAÇÃO"    
    Em Grade de Aula , Em Período, selecionar "MANHÃ"
    Em Grade de Aula, Em Horário Inicial, inserir "07:00"
    Em Grade de Aula, Em Horário Final, inserir "11:40"
    Em Grade de Aula, Em Formato, selecionar "Grade Semanal"
    Em Grade de Aula, Em Tipo, selecionar "AULA REGULAR"
    Em Grade de Aula, Em Hora, inserir "07:00"
    Em Grade de Aula, Em Duração em Minutos, inserir "60"
    Clicar em Adicionar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar  
    Em Ano Letivo, selecionar o ano corrente    
    Em Grade de Aula, Em Descrição, inserir "TARDE AUTOMAÇÃO"    
    Em Grade de Aula , Em Período, selecionar "TARDE"
    Em Grade de Aula, Em Horário Inicial, inserir "13:00"
    Em Grade de Aula, Em Horário Final, inserir "17:00"
    Em Grade de Aula, Em Formato, selecionar "Grade Semanal"
    Em Grade de Aula, Em Tipo, selecionar "AULA REGULAR"
    Em Grade de Aula, Em Hora, inserir "13:00"
    Em Grade de Aula, Em Duração em Minutos, inserir "60"
    Clicar em Adicionar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal    

    Clicar em Cadastrar  
    Em Ano Letivo, selecionar o ano corrente    
    Em Grade de Aula, Em Descrição, inserir "TARDE AEE AUTOMAÇÃO"    
    Em Grade de Aula , Em Período, selecionar "TARDE"
    Em Grade de Aula, Em Horário Inicial, inserir "13:00"
    Em Grade de Aula, Em Horário Final, inserir "17:00"
    Em Grade de Aula, Em Formato, selecionar "Grade Semanal"
    Em Grade de Aula, Em Tipo, selecionar "AULA REGULAR"
    Em Grade de Aula, Em Hora, inserir "13:00"
    Em Grade de Aula, Em Duração em Minutos, inserir "60"
    Clicar em Adicionar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal    


Cenário 36: Funcionalidade Professor – Secretaria
    [Documentation]    Esse teste verifica se é possível Habilitar
    ...                E Desabilitar o Gerenciamento de Lista Piloto   
    [Tags]             Gerenciamento de Lista Piloto - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Pessoas"
    Entrar na funcionalidade "Pessoa"
    Clicar em Cadastrar    
    Verificar se aparece o texto "Cadastrar Pessoa"
    Em Cadastro de Pessoa, no campo Nome, para o Professor inserir o nome "Professor Automação"   
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Masculino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "24/04/1993"
    Clicar no checkbox Pessoa não possui correio eletrônico
    Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"
    Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "SAO PAULO"
    No campo CPF, inserir um CPF válido
    No campo CPF Responsável, inserir um CPF válido     
    Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Preta"
    Em Cadastro de Pessoa, no campo CEP, inserir o CEP "02176-010"
    Em Cadastro de Pessoa, no campo Número, inserir o número "13" 
    Em Cadastro de Pessoa, no campo Zona, selecionar "Urbana"
    Em Cadastro de Pessoa, no campo Localização difereciada, clicar em "Área de Assentamento"

    Clicar em Salvar
    Clicar em Não no Modal

    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Professor"
    Clicar em Cadastrar
    Em Professor, em Pesquisa, em Nome iserir "Professor Automação"    
    Clicar em Pesquisar
    Em Professor, em Pesquisar, selecionar o Professor Automação
    Em Professor, em Componente Curricular, selecionar "Língua Portuguesa"
    Em Professor, em Componente Curricular, selecionar "Matemática"
    Em Professor, em Componente Curricular, selecionar "CIêNCIAS DA NATUREZA"
    Em Professor, em Componente Curricular, selecionar "História"
    Em Professor, em Componente Curricular, selecionar "Geografia"
    Em Professor, em Componente Curricular, selecionar "Artes"    
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outro professor?"
    Clicar em Não no Modal

    Em Professor, na pesquisa, inserir "Professor Automação"
    Clicar em Pesquisar
    Em Professor, na pesquisa, clicar em Vincular Professor 
    Em Professor, em Situação, selecionar "Ativo"
    Em Professor, em Busca da Escola, inserir "Jornalista Maria"
    Clicar em Pesquisar
    Em Professor, na pesquisa, selecionar a escola EM ESCOLA TESTE DE VERSÃO RDN AUTOMAÇÃO   
    Clicar em Adicionar
    Visualizar a mensagem: "Professor vinculado a unidade escolar com sucesso."
    Clicar em OK no Modal



Cenário 37: Funcionalidade Programação de Processo – Secretaria
    [Documentation]    Esse teste verifica se é possível criar uma Programação de Processo
    [Tags]             Programação de Processo - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "Programação de Processo"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente 
    Em Programação de Processo, em Tipo de Processo selecionar "TRANSFERENCIA"           
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"        
    Em Programação de Processo, em Ambiente Utilizado selecionar Gier   
    Em Programação de Processo, em Data Inicio informar uma data do ano letivo corrente
    Em Programação de Processo, em Data Fim informar uma data do ano letivo corrente    
    Em Programação de Processo, em Hora Inicio inserir "07:00"    
    Em Programação de Processo, em Hora Fim inserir "23:00"                
    Em Programação de Processo, em Dias da Semana Inserir "Dia da Semana"
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Voltar  
    Em Ano Letivo, selecionar o ano corrente   
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"  
    Clicar em Pesquisar 
    Em Programação de Processo, clicar em Ações e Editar     
    Em Programação de Processo, Em Editar, em Data Inicio informar uma data do ano letivo corrente    
    Em Programação de Processo, Em Editar, em Data Fim informar uma data do ano letivo corrente        
    Em Programação de Processo, em Hora Inicio inserir "05:00"    
    Em Programação de Processo, em Hora Fim inserir "22:00"                
    Em Programação de Processo, em Dias da Semana Inserir "Todos"        
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente   
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"  
    Clicar em Pesquisar 
    Em Programação de Processo, clicar em Ações e Editar   
    Em Programação de Processo, Em editar no Grid, clicar em Ações e Editar
    Em Programação de Processo, em Hora Inicio inserir "06:00"    
    Em Programação de Processo, em Hora Fim inserir "23:00" 
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso." 
    Clicar em OK no Modal
      
    Em Programação de Processo, Em editar no Grid, clicar em Ações e Excluir
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Clicar em OK no Modal
    Clicar em Voltar

    Clicar em Limpar
    Em Ano Letivo, selecionar o ano corrente   
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE" 
    Clicar em Pesquisar    
    Em Programação de Processo, clicar em Ações e Excluir
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"  
    Clicar em Sim no Modal 

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente 
    Em Programação de Processo, em Tipo de Processo selecionar "TRANSFERENCIA"           
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"        
    Em Programação de Processo, em Ambiente Utilizado selecionar Gier   
    Em Programação de Processo, em Data Inicio informar uma data do ano letivo corrente
    Em Programação de Processo, em Data Fim informar uma data do ano letivo corrente    
    Em Programação de Processo, em Hora Inicio inserir "07:00"    
    Em Programação de Processo, em Hora Fim inserir "23:00"                
    Em Programação de Processo, em Dias da Semana Inserir "Dia da Semana"
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal
    Clicar em Voltar  
    Em Ano Letivo, selecionar o ano corrente   
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"  
    Clicar em Pesquisar  

Cenário 38: Funcionalidade Processo de Matrícula – Secretaria
    [Documentation]    Esse teste verifica se é possível criar um Processo de Matrícula 
    [Tags]             Processo de Matrícula - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "Processo de Matrícula"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente    
    Em Processo de Matrícula, em Data Portaria, informar uma data do ano letivo corrente                                 
    Em Processo de Matrícula, em Portaria, inserir "Processo de Matrícula Automação"
    Em Processo de Matrícula, em Descrição, digitar a descrição "Processo de Matrícula Automação Qa"        
    Em Processo de Matrícula, em Origem das Vagas, selecionar "Vagas Reais"    
    Em Processo de Matrícula, em Iníc. Lanç.Vagas, informar uma data do ano letivo corrente    
    Em Processo de Matrícula, em Fim. Lanç.Vagas, informar uma data do ano letivo corrente        
    Em Processo de Matrícula, em Iníc. Pré-Matrícula, informar uma data do ano letivo corrente
    Em Processo de Matrícula, em Fim Pré-Matrícula, informar uma data do ano letivo corrente 
    Em Processo de Matrícula, em Matrícula Excedente, selecionar "Não Permite"
    Em Processo de Matrícula, em Encaminhamento, digitar "1"
    Em Processo de Matrícula, em Matrícula Portal, digitar "0"
    Em Processo de Matrícula, em Situação Encaminhamento, selecionar "Sem Situação Final"
    Em Processo de Matrícula, em Previsão no Encaminhamento, selecionar "Não"
    Em Processo de Matrícula, em Processamento Manual, selecionar "Sim"
    Em Processo de Matrícula, em Data Base Idade, informar uma data do ano letivo corrente
    Em Processo de Matrícula, em Idade Base EJA, digitar "15"
    Clicar em Salvar 
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal 

    Em Ano Letivo, selecionar o ano corrente   
    Em Consultar Processo de Matrícula, em Descrição, inserir Processo de Matrícula Cadastrado 
    Clicar em Pesquisar 
    Em Processo de Matricula, Clicar em Ações e Editar
    Em Processo de Matrícula, em Editar, inserir a descrição "Teste Processo de Matrícula Automação Editado Qa"         
    Clicar em Salvar 
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Consultar Processo de Matrícula, em Descrição, inserir Processo de Matrícula Editado       
    Clicar em Pesquisar                 
    Em Processo de Matrícula, Clicar em Ações e Excluir
    Visualizar a mensagem: "Deseja excluir o registro?"
    Clicar em Sim no Modal
    Visualizar a mensagem: "Excluído com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente    
    Em Processo de Matrícula, em Data Portaria, informar uma data do ano letivo corrente                                 
    Em Processo de Matrícula, em Portaria, inserir "Teste Processo de Matrícula Automação"
    Em Processo de Matrícula, em Descrição, digitar a descrição "Teste Processo de Matrícula Automação Qa"        
    Em Processo de Matrícula, em Origem das Vagas, selecionar "Vagas Reais"    
    Em Processo de Matrícula, em Iníc. Lanç.Vagas, informar uma data do ano letivo corrente    
    Em Processo de Matrícula, em Fim. Lanç.Vagas, informar uma data do ano letivo corrente        
    Em Processo de Matrícula, em Iníc. Pré-Matrícula, informar uma data do ano letivo corrente
    Em Processo de Matrícula, em Fim Pré-Matrícula, informar uma data do ano letivo corrente 
    Em Processo de Matrícula, em Matrícula Excedente, selecionar "Não Permite"
    Em Processo de Matrícula, em Encaminhamento, digitar "1"
    Em Processo de Matrícula, em Matrícula Portal, digitar "0"
    Em Processo de Matrícula, em Situação Encaminhamento, selecionar "Sem Situação Final"
    Em Processo de Matrícula, em Previsão no Encaminhamento, selecionar "Não"
    Em Processo de Matrícula, em Processamento Manual, selecionar "Sim"
    Em Processo de Matrícula, em Data Base Idade, informar uma data do ano letivo corrente
    Em Processo de Matrícula, em Idade Base EJA, digitar "15"
    Clicar em Salvar 
    Clicar em OK no Modal


Cenário 39: Funcionalidade Processo de Transferência Infantil - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Origem, selecionar "Berçario"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Destino, selecionar "Berçario"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação Editar
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Origem, selecionar "Pré-Escola"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Destino, selecionar "Pré-Escola"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Atualizado com Sucesso."
    Clicar em OK no Modal


    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação Visualizar
    Clicar em Voltar
    Clicar em Limpar

    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Processo de Transferência, no Resultado na Busca para o PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO, clicar na ação excluir    
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Visualizar a mensagem: "Nenhum registro foi encontrado."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA INFANTIL AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Origem, selecionar "Berçario"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Destino, selecionar "Berçario"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Origem, selecionar "Pré-Escola"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação Infantil"
    Em Processo de Transferência, Em Curso Destino, selecionar "Pré-Escola"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal
    

Cenário 40: Funcionalidade Processo de Transferência Fundamental - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA FUNDAMENTAL AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Ensino Fundamental"
    Em Processo de Transferência, Em Curso Origem, selecionar "Ensino Fundamental"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Ensino Fundamental"
    Em Processo de Transferência, Em Curso Destino, selecionar "Ensino Fundamental"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal


Cenário 41: Funcionalidade Processo de Transferência EJA - 1º Semestre Ciclo I - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EJA 1º SEMESTRE C1 AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Processo de Transferência, Em Curso Origem, selecionar "EJA - 1º Semestre - Ciclo 1"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Processo de Transferência, Em Curso Destino, selecionar "EJA - 1º Semestre - Ciclo 1"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal


Cenário 42: Funcionalidade Processo de Transferência EJA - 1º Semestre Ciclo II - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EJA 1º SEMESTRE C2 AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Processo de Transferência, Em Curso Origem, selecionar "EJA - 1º Semestre - Ciclo 2"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação de Jovens e Adultos 1º Semestre"
    Em Processo de Transferência, Em Curso Destino, selecionar "EJA - 1º Semestre - Ciclo 2"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal


Cenário 43: Funcionalidade Processo de Transferência EJA - 2º Semestre Ciclo I - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EJA 2º SEMESTRE C1 AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Processo de Transferência, Em Curso Origem, selecionar "EJA - 2º Semestre - Ciclo 1"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Processo de Transferência, Em Curso Destino, selecionar "EJA - 2º Semestre - Ciclo 1"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal

Cenário 44: Funcionalidade Processo de Transferência EJA - 2º Semestre Ciclo II - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EJA 2º SEMESTRE C2 AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Processo de Transferência, Em Curso Origem, selecionar "EJA - 2º Semestre - Ciclo 2"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação de Jovens e Adultos 2º Semestre"
    Em Processo de Transferência, Em Curso Destino, selecionar "EJA - 2º Semestre - Ciclo 2"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal

Cenário 45: Funcionalidade Processo de Transferência EJA Anual - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EJA ANUAL AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "EJA - Anual"
    Em Processo de Transferência, Em Curso Origem, selecionar "EJA - Anual - Ciclo 1"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "EJA - Anual"
    Em Processo de Transferência, Em Curso Destino, selecionar "EJA - Anual - Ciclo 1"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal


Cenário 46: Funcionalidade Processo de Transferência Educação Especial Exclusiva - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA EEE AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Educação Especial Exclusiva"
    Em Processo de Transferência, Em Curso Origem Educação Especial Exclusiva, selecionar "Educação Especial Exclusiva"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Educação Especial Exclusiva"
    Em Processo de Transferência, Em Curso Destino, para Educação Especial Exclusiva selecionar "Educação Especial Exclusiva"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal

Cenário 47: Funcionalidade Processo de Transferência Atendimento Educacional Especializado - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de um Processo de Transferência
    [Tags]             Processo de Transferência | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na Funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Em Processo de Transferência, em Descrição, preencher com "PROCESSO TRANFERÊNCIA AEE AUTOMAÇÃO"    
    Em Ano Letivo, selecionar o ano corrente
    Em Processo de Transferência, Em Exige Renovação, selecionar "Não"
    Em Processo de Transferência, Em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Origem. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Origem, selecionar "Atendimento Educacional Especializado"
    Em Processo de Transferência, Em Curso Origem Atendimento Educacional Especializado, selecionar "Atendimento Educacional Especializado"    
    Em Processo de Transferência, Em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, Em Esfera Administrativa de Destino. selecionar "Municipal"
    Em Processo de Transferência, Em Nível de Ensino de Destino, selecionar "Atendimento Educacional Especializado"
    Em Processo de Transferência, Em Curso Destino Atendimento Educacional Especializado, selecionar "Atendimento Educacional Especializado"
    Em Processo de Transferência, Em Quantidade de Dias para efetivar transferência, digitar "5"
    Em Processo de Transferência, Em Tipo de Transferência, selecionar "Normal"
    Em Processo de Transferência, Em Permite Transferência por Excedência, selecionar "Não"    
    Em Processo de Transferência, Em Exige Aprovação da Secretaria, selecionar o box
    Clicar em Incluir 
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Incluido com Sucesso."
    Clicar em OK no Modal

Cenário 48: Funcionalidade Turma Regular – Fundamental
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e exclusão de uma turma da Etapa Regular
    [Tags]             Turma Regular - Fundamental | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Turmas"
    Em Turma, Clicar em Nova Turma Regular    
    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Ciclo, selecionar "1º Ano"    
    Em Turma, em Periodo, selecionar "MANHÃ"    
    Em Turma, selecionar a Turma "C"        
    Em Turma, selecionar o calendário "CALENDÁRIO OFICIAL FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"     
    Em Turma, em Tipo da Turma para Sed, selecionar "PADRÃO"
    Em Turma, em Grade de Aula, selecionar "EF - 07:00"       
    Em Turma, em Programa Curricular, selecionar "EF CICLO I - 1º ANO AUTOMACAO"
    Em Turma, selecionar SALA TESTE AUTOMAÇÃO               
    Em Turma, em Proposta de Atendimento, inserir a quantidade "30" 
    Em Turma, em Professor Responsável, selecionar o primeiro professor da lista   
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja Cadastrar outra Turma?"
    Clicar em Não no Modal
    Clicar em Limpar

    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Periodo, selecionar "MANHÃ"
    Em Turma, em Ciclo, selecionar "1º Ano" 
    Clicar em Pesquisar    
    Em Turma, na Consulta, clicar em Ações e Visualizar 
    Clicar em Voltar

    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Periodo, selecionar "MANHÃ"
    Em Turma, em Ciclo, selecionar "1º Ano" 
    Clicar em Pesquisar  
    Em Turma, na Consulta, clicar em Ações e Editar
    Em Turma, em Proposta de Atendimento, inserir a quantidade "20" 
    Clicar em Salvar
    Clicar em OK no Modal   
    
    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Periodo, selecionar "MANHÃ"
    Em Turma, em Ciclo, selecionar "1º Ano"
    Clicar em Pesquisar  
    Em Turma, na Consulta, clicar em Ações e Excluir
    Clicar em Sim no Modal
    Clicar em OK no Modal 

    Em Turma, Clicar em Nova Turma Regular    
    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Ciclo, selecionar "1º Ano"    
    Em Turma, em Periodo, selecionar "MANHÃ"    
    Em Turma, selecionar a Turma "C"        
    Em Turma, selecionar o calendário "CALENDÁRIO OFICIAL FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"
    Em Turma, em Tipo da Turma para Sed, selecionar "PADRÃO"     
    Em Turma, em Grade de Aula, selecionar "EF - 07:00"       
    Em Turma, em Programa Curricular, selecionar "EF CICLO I - 1º ANO AUTOMACAO"
    Em Turma, selecionar SALA TESTE AUTOMAÇÃO               
    Em Turma, em Proposta de Atendimento, inserir a quantidade "30" 
    Em Turma, em Professor Responsável, selecionar o primeiro professor da lista   
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja Cadastrar outra Turma?"
    Clicar em Não no Modal

    Em Ano Letivo, selecionar o ano corrente
    Em Turma, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em Turma, em Curso, selecionar "Ensino Fundamental"
    Em Turma, em Periodo, selecionar "MANHÃ"
    Em Turma, em Ciclo, selecionar "1º Ano" 
    Clicar em Pesquisar    
    Em Turma, na Consulta, clicar em Alocar Professor 
    # Em Turma, em Componente Curricular, selecionar "Artes"
    # Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir
    Em Turma, em Componente Curricular, selecionar "CIENCIAS FISICAS E BIOLOGICAS"
    Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir
    Em Turma, em Componente Curricular, selecionar "Geografia"
    Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir
    Em Turma, em Componente Curricular, selecionar "História"
    Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir
    Em Turma, em Componente Curricular, selecionar "Língua Portuguesa"
    Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir
    Em Turma, em Componente Curricular, selecionar "Matemática"
    Em Turma, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    Clicar em Incluir

Cenário 49: Funcionalidade Matricular Estudante Regular - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a matrícula 
    ...                de uma pessoa em uma turma regular na escola
    [Tags]            Matricular Estudante Regular - Escola | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Alunos"
    Entrar na funcionalidade "Alunos"    
    Clicar no botão Nova Matrícula
    Em Ano Letivo, selecionar o ano corrente
    Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    Clicar em Pesquisar
    Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    Clicar em Sim no Modal
    Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    Clicar no checkbox Pessoa não possui correio eletrônico
    Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    No campo CPF, inserir um CPF válido
    No campo CPF Responsável, inserir um CPF válido
    Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    Clicar no campo CEP, inserir o CEP 
    Clicar no campo Número, inserir o número
    Clicar em Incluir
    Clicar em Salvar
    Visualizar a mensagem: "Alteração realizada com sucesso"
    Clicar em OK no Modal
    Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    Em Matricular Aluno, em Número do Ra, inserir "0"
    Em Matricular Aluno, em Dígito do Ra, inserir "1"
    Em Matricular Aluno, em UF do RA, selecionar "SP"
    Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    Clicar no Botão Pesquisar para a busca do Responsável  
    Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    Clicar em Sim no Modal
    Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal
    Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    Em Matricular Aluno, Clicar na opção Responsável Legal
    Em Matricular Aluno, Clicar em Inserir Responsável
    Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    Em Turno, selecionar "MANHÃ"
    Em campo Ciclo selecionar "1º Ano"    
    Em Matricular Aluno, Clicar na turma EF 1C-M
    Clicar no Botão Matricular Aluno 
    Clicar em Sim no Modal
    Clicar em Sim no Modal
    Clicar em Sim no Modal

Cenário 50: Funcionalidade Gerenciamento de Lista Piloto – Secretaria
    [Documentation]    Esse teste verifica se é possível Habilitar
    ...                E Desabilitar o Gerenciamento de Lista Piloto   
    [Tags]             Gerenciamento de Lista Piloto - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerenciamento de Lista Piloto"    
    Em Gerenciamento de Lista Piloto, em Etapa/Modalidade selecionar "Ensino Fundamental"    
    Em Gerenciamento de Lista Piloto, em Agrupamento, selecionar "Ensino Fundamental"
    Em Gerenciamento de Lista Piloto, em Ciclo, selecionar "1º Ano"
    Em Gerenciamento de Lista Piloto, em Escola, selecionar "EM MAISA APARECIDA RIBEIRO"
    Clicar em Pesquisar
    Clicar no CheckBox Todos
    Clicar em Fechar

    Visualizar a mensagem: "Fechamento da Lista Piloto Concluído com Sucesso."
    Clicar em OK no Modal
    Clicar no CheckBox Todos
    Em Gerencimento de Lista Piloto, clicar em Abrir Listas
    Visualizar a mensagem: "Abertura da Lista Piloto Concluído com Sucesso."
    Clicar em OK no Modal

Cenário 51: Funcionalidade Solicitações de Transferência - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relatório de Beneficiários de Programas Educacionais e Socio Educacionais | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão de Alunos"
    Entrar na funcionalidade "Solicitações de Transferência"
    Em Ano Letivo, selecionar o ano corrente
    Em Solicitações de Transferência, em Escola, selecionar "Todas Escolas"
    Em Solicitações de Transferência, em De, inserir uma data do ano letivo corrente    
    Em Solicitações de Transferência, em Até, inserir uma data do ano letivo corrente
    Clicar em Pesquisar
    
    Em Ano Letivo, selecionar o ano corrente
    Em Solicitações de Transferência, em Escola, selecionar "Todas Escolas"
    Em Solicitações de Transferência, em De, inserir uma data do ano letivo corrente
    Em Solicitações de Transferência, em Até, inserir uma data do ano letivo corrente
    Em Solicitações de Transferência, em Tipo de Solicitação, selecionar "Recebidas"
    Clicar em Pesquisar


Cenário 52: Funcionalidade Biblioteca - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                edição, visualização e exclusão de uma Biblioteca
    [Tags]             Biblioteca | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Biblioteca"
    Entrar na Funcionalidade "Cadastro de Biblioteca"
    Clicar em Cadastrar
    Em Biblioteca, em Tipo de Estabelecimento, selecionar "Biblioteca Pública"
    Em Biblioteca, em Tipo de Biblioteca, selecionar "Biblioteca da Educação"
    Em Biblioteca, em Nome da Biblioteca, digitar "BIBLIOTECA TERESA BENVINDAHERVEY COSTA MAIA AUTOMAÇÃO"
    Em Biblioteca, em Acervo Público, selecionar "Sim"
    # Em Biblioteca, em Horário de abertura, digitar "07:00"
    # Em Biblioteca, em Horário de fechamento, digitar "18:00"
    Em Biblioteca, em Dias de funcionamento, selecionar "Segunda-feira, Terça-feira, Quarta-feira, Quinta-feira e Sexta-feira"
    Clicar em Incluir
    Em Endereço, em Cep, digitar "06708-270"
    Em Endereço, em numero, digitar "1"
    Em Biblioteca, em Correio eletrônico, digitar "testeaut2@gmail.com"
    Em Biblioteca, em Correio eletrônico, clicar em Incluir    
    Em Biblioteca, em Tipo de Telefone, selecionar "Comercial"
    Em Biblioteca, em DDD, digitar "11"
    Em Biblioteca, em Telefone, digitar "4702-6204"
    Clicar em "Adicionar Número"
    Em Biblioteca, em Permite emissão do recibo de empréstimo e devolução, selecionar "SIM"
    Clicar em Salvar

Cenário 53: Funcionalidade Competências - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                edição, visualização e exclusão de uma Competência
    [Tags]             Competências | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Alimentação Escolar"
    Entrar na Funcionalidade "Competências"
    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "JANEIRO - 1ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Janeiro, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Janeiro, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Janeiro, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Janeiro, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal
    
    Em Nome do Período de Lançamento, digitar "JANEIRO - 1ª QUINZENA AUTOMACAO"
    Clicar em Pesquisar 
    Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO, clicar nas ações Editar            
    Em Nome do Período de Lançamento, digitar "JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO"
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

    Em Nome do Período de Lançamento, digitar "JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO"
    Clicar em Pesquisar 
    Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO, clicar nas ações Visualizar 
    Clicar em Voltar 
    
    Em Nome do Período de Lançamento, digitar "JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO"
    Clicar em Pesquisar 
    Em Nome do Período de Lançamento, na grid JANEIRO - 1ª QUINZENA AUTOMACAO EDITADO, clicar nas ações Excluir     
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Visualizar a mensagem: "Exclusão não permitida, existe(m) apontamento(s) nesse período de competência"
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "JANEIRO - 2ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Janeiro 2 quinzena, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "FEVEREIRO - 1ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Fevereiro, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Fevereiro, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Fevereiro, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Fevereiro, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "FEVEREIRO - 2ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Fevereiro 2 quinzena, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "MARÇO - 1ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Março, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Março, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Março, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Março, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "MARÇO - 2ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Março 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Março 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Março 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Março 2 quinzena, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal


    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "ABRIL - 1ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Abril, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Abril, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Abril, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Abril, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "ABRIL - 2ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Abril 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Abril 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Abril 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Abril 2 quinzena, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "MAIO - 1ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Maio, inserir uma data do ano letivo corrente
    Em Competências, em Fim da Competência de Maio, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Maio, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Maio, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

    Clicar em Cadastrar
    Em Nome do Período de Lançamento, digitar "MAIO - 2ª QUINZENA AUTOMACAO"
    Em Competências, em Início da Competência de Maio 2 quinzena, inserir uma data do ano letivo corrente    
    Em Competências, em Fim da Competência de Maio 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Maio 2 quinzena, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Maio 2 quinzena, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal

Cenário 54: Funcionalidade Solicitação de Liberação de Aula - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Solicitação de Liberação de Aula | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão de Alunos"
    Entrar na funcionalidade "Solicitação de Liberação de Aula"
    Em Ano Letivo, selecionar o ano corrente    
    Em Solicitação de Liberação de Aula, em Escola, selecionar "CE MAGALI DO NASCIMENTO VIEIRA ARIAS"        
    Clicar em Pesquisar
    # Em Solicitação de Liberação de Aula, em Resultados da Busca, clicar no "Checkbox" referente a Data, Turma, Componente Curricular e Professor. EX: 03/02/2023 / ETAPA I - A-M /CAMPOS DE EXPERIÊNCIA	/ ARLY DE OLIVEIRA	"
    # Em Solicitação de Liberação de Aula, clicar em Liberar Aulas

Cenário 55: Funcionalidade Escola Autorizada a Receber Matrícula
    [Documentation]    Esse teste efetua a configuração das escolas que
    ...                estão autorizadas a receber matrícula             
    [Tags]             Escola Autorizada A Receber Matrícula | Fluxo Positivo    
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "ESCOLA AUTORIZADA a RECEBER MATRÍCULA"
    Em Escola Autorizada A Receber Matrícula, em Tipo de Estabelecimento, selecionar "TODOS"    
    Em Escola Autorizada A Receber Matrícula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Em Escola Autorizada A Receber Matrícula, verificar se as opções estão selecionadas, e selecionar caso não estejam    
    Clicar em Salvar
    Clicar em OK no Modal
    Clicar em Pesquisar
    Em Escola Autorizada A Receber Matrícula, verificar se as opções foram salvas corretamente      

Cenário 56: Funcionalidade Controle Diário de Frequência - Fundamental
    [Documentation]    Esse teste verifica se é possível consultar e registrar frequencia, 
    ...                avaliação e campo de experiência  para a Etapa Fundamental
    [Tags]             Controle de Frequencia - Fundamental | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    # Entrar no módulo "Alunos"
    # Entrar na funcionalidade "Alunos"    
    # Clicar no botão Nova Matrícula
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
 
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal

    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
 
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
 
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
 
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
   
    # Em Ano Letivo, selecionar o ano corrente
    # Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"
    # Clicar em Pesquisar
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    # Clicar em Sim no Modal
    # Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao"    
    # Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    # Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "28/03/2000"   
    # Clicar no checkbox Pessoa não possui correio eletrônico
    # Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    # Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"    
    # Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "COTIA"
    # No campo CPF, inserir um CPF válido
    # No campo CPF Responsável, inserir um CPF válido
    # Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    # Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    # Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    # Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    # Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Não Declarada"
    # Clicar no campo CEP, inserir o CEP 
    # Clicar no campo Número, inserir o número
    # Clicar em Incluir
    # Clicar em Salvar
    # Visualizar a mensagem: "Alteração realizada com sucesso"
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Número Inep do Aluno, inserir "3"    
    # Em Matricular Aluno, em Número do Ra, inserir "0"
    # Em Matricular Aluno, em Dígito do Ra, inserir "1"
    # Em Matricular Aluno, em UF do RA, selecionar "SP"
    # Em Matricular Aluno, em Número RM(Registro de Matrícula), inserir "3"
    # Em Matricular Aluno, em Tipo de Pesquisa, selecionar "CPF"
    # Em Matricular Aluno, no campo CPF do Responsável, inserir um CPF válido
    # Clicar no Botão Pesquisar para a busca do Responsável  
    # Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro rapido?"
    # Clicar em Sim no Modal
    # Em Cadastro Rápido de Pessoa, em Nome Completo, inserir "Responsável Teste Automação"    
    # Em Cadastro Rápido de Pessoa, em Dt. de Nascimento, inserir "01/01/1990"
    # Em Cadastro Rápido de Pessoa, em Sexo, selecionar "Feminino"
    # Em Cadastro Rápido de Pessoa, em CPF, inserir um CPF válido
    # Clicar em Salvar
    # Visualizar a mensagem: "Cadastro efetuado com sucesso."
    # Clicar em OK no Modal
    # Em Matricular Aluno, em Grau de Parentesco, selecionar "Mãe"
    # Em Matricular Aluno, Clicar na opção Responsável Legal
    # Em Matricular Aluno, Clicar em Inserir Responsável
    # Em Matricular Aluno, em Data de Matricula, inserir uma data do ano letivo corrente
    # Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    # Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    # Em Matricular Aluno, em UF , selecionar "Sao Paulo"
    # Em Etapa/Modalidade selecionar "Ensino Fundamental"
    # Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    # Em Turno, selecionar "MANHÃ"
    # Em campo Ciclo selecionar "1º Ano"    
    # Em Matricular Aluno, Clicar na turma EF 1C-M
    # Clicar no Botão Matricular Aluno 
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal
    # Clicar em Sim no Modal

    Entrar no módulo "Pedagógico"
    Entrar na funcionalidade "Controle Diário de Frequência"
    No controle de frequência, em Etapa/Modalidade, selecionar "Ensino Fundamental"    
    No controle de frequência, em Professor, selecionar "PROFESSOR AUTOMAÇÃO"
    No controle de frequência, em Turma, selecionar "EF 1C-M"
    Clicar em Pesquisar
    Retirar as faltas marcadas, caso houver
    Cancelar as aulas abertas, caso houver
    Iniciar as aulas na semana    
    Registrar faltas para os 4 primeiros alunos frequentes
    Clicar em Pesquisar
    Verificar se o primeiro aluno possui 4 faltas e frequencia 0
    Verificar se o segundo aluno possui 3 faltas e frequencia 25
    Verificar se o terceiro aluno possui 2 faltas e frequencia 50
    Verificar se o quarto aluno possui 1 falta e frequencia 75
    Verificar se o quinto aluno possui 0 faltas e frequencia 100
    Verificar se um aluno que não esteja matriculado possui as faltas bloqueadas
    Desmarcar as faltas registradas
    Clicar em Avaliações
    Verificar se aparece o texto "Avaliações e Frequências"

Cenário 57: Funcionalidade Lista Piloto Retrato - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Matricular Estudante Regular - Escola | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Lista Piloto (Retrato)"    
    Em Lista Piloto, em Etapa/Modalidade, selecionar Ensino Fundamental 
    Em Lista Piloto, em Turma, selecionar EF 1C-M
    Clicar em Imprimir
    Em Lista Piloto, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros    

Cenário 58: Funcionalidade Lista Piloto Paisagem - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Lista Piloto Paisagem - Escola | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Lista Piloto (Paisagem)"    
    Em Lista Piloto Paisagem, em Etapa/Modalidade, selecionar Ensino Fundamental 
    Em Lista Piloto Paisagem, em Turma, selecionar EF 1C-M
    Clicar em Imprimir
    Em Lista Piloto Paisagem, em Imprimir, verificar se o Relatório de Lista Piloto (Paisagem) foi aberto sem erros    

Cenário 59: Funcionalidade Relatório de Beneficiários de Programas Educacionais e Socio Educacionais - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relatório de Beneficiários de Programas Educacionais e Socio Educacionais | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão de Alunos"
    Entrar na funcionalidade "Beneficiários de Programas"
    Em Beneficiários de Programas, em Escola, selecionar "EM JORNALISTA MARIA DO CARMO DE ALMEIDA"
    Em Beneficiários de Programa, clicar em "Relatório de Beneficiários de Programas Educacionais e Socio Educacionais"
    Em Beneficiários de Programa. em Imprimir, verificar se o relatório foi aberto sem erros

Cenário 60: Funcionalidade Relação de Alunos com Necessidades Especiais - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relação de Alunos com Necessidades Especiais | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatorios de Gestão"
    Entrar na funcionalidade "Relação de Alunos com Necessidades Especiais"
    Em Relação de Alunos com Necessidades Especiais, em Escola, selecionar "CEUC (EE Diego Cristian Bazilio Camargo)"    
    Clicar em Imprimir
    Em Relação de Alunos com Necessidades Especiais, em Imprimir, verificar se o relatório foi aberto sem erros

Cenário 61: Funcionalidade Atestado de Escolaridade - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Atestado de Escolaridade - Escola | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatorios de Alunos"
    Entrar na funcionalidade "Atestado de Escolaridade"    
    Em Atestado de Escolaridade, em Turma, selecionar EF 1C-M
    Em Atestado de Escolaridade, em Aluno, selecionar TESTE ALUNO AUTOMAÇÃO
    Clicar em Imprimir
    Em Atestado de Escolaridade, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros  
Cenário 62: Funcionalidade Relação de Alunos Matriculados - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relação de Alunos Matriculados  | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Relação de Alunos Matriculados"
    Em Relação de Alunos Matriculados, em Escola, selecionar "CE BAIRRO DO SÃO MIGUEL"    
    Clicar em Imprimir
    Em Relação de Alunos Matriculados, em Imprimir, verificar se o relatório foi aberto sem erros

Cenário 63: Funcionalidade Motorista - Secretaria 
    [Documentation]    Esse teste verifica se é possivel realizar o 
    ...                Cadastro, ediçõ, visualização e exclusã de um Motorista
    [Tags]             Motorista - Secretaria| Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Pessoas"
    Entrar na funcionalidade "Pessoa"
    Clicar em Cadastrar
    Verificar se aparece o texto "Cadastrar Pessoa"
    Para o Morotista, em Cadastro de Pessoa, no campo Nome, inserir o nome "MOTORISTA AUTOMAÇÃO"    
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Masculino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "24/04/1993"
    Clicar no checkbox Pessoa não possui correio eletrônico
    Em Cadastro de Pessoa, no campo Nacionalidade, selecionar "Brasileira"
    Em Cadastro de Pessoa, no campo UF Nascimento, selecionar "SP"
    Em Cadastro de Pessoa, no campo Cidade de Nascimento, selecionar "SAO PAULO"
    No campo CPF, inserir um CPF válido
    No campo CPF Responsável, inserir um CPF válido     
    Em Cadastro de Pessoa, no campo Carteira de Identidade ou R.N.E., inserir um RG válido
    Em Cadastro de Pessoa, no campo Dígito, inserir o dígito do RG
    Em Cadastro de Pessoa, no campo Órgão Emissor, selecionar "SSP"
    Em Cadastro de Pessoa, no campo Data de Expedição, inserir a data "20/01/2020"
    Em Cadastro de Pessoa, no campo Cor/Raça, selecionar "Preta"
    Em Cadastro de Pessoa, no campo CEP, inserir o CEP "02176-010"
    Em Cadastro de Pessoa, no campo Número, inserir o número "13"
    Clicar em Incluir
    Clicar em Salvar
    Clicar em Não no Modal

    Entrar no módulo "Transportes"
    Entrar na funcionalidade "Motoristas"    
    Clicar em Cadastrar 
    Em Motorista, Em Busca Rápida, em Nome inserir "MOTORISTA AUTOMAÇÃO"
    Em Motorista, Em Busca Rápida, em Data de nascimento inserir "24/04/1993"
    Clicar em Pesquisar
    Em Motorista, Em Dados do Motorista, em CNH, inserir "589746325"
    Em Motorista, Em Categoria, inserir "B"
    Em Motorista, Em Validade, inserir uma data do ano letivo corrente    
    Em Motorista, clicar no "checkbox"
    Clicar em Salvar
    Clicar em OK no Modal

    Em Motorista, em Motorista, inserir "MOTORISTA AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Mototista, em consulta do Motorista, clicar na ação Editar 
    Em Motorista, Em Categoria, inserir "A"
    Clicar em Salvar 
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal
    
    Em Motorista, em Motorista, inserir "MOTORISTA AUTOMAÇÃO"
    Clicar em Pesquisar
    Em Mototista, em consulta do Motorista, clicar na ação Excluir 
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal
    Visualizar a mensagem: "Registro excluído com sucesso"
    Clicar em OK no Modal

    Clicar em Cadastrar 
    Em Motorista, Em Busca Rápida, em Nome inserir "Ludmila Sousa Coutinho"
    Em Motorista, Em Busca Rápida, em Data de nascimento inserir "24/04/1993"
    Clicar em Pesquisar
    Em Motorista, Em Dados do Motorista, em CNH, inserir "589746325"
    Em Motorista, Em Categoria, inserir "B"
    Em Motorista, Em Validade, inserir uma data do ano letivo corrente    
    Em Motorista, clicar no "checkbox"    
    Clicar em Salvar
    Clicar em OK no Modal



