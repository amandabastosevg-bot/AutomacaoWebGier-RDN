*** Settings ***
Documentation     Esse teste verifica se é possível efetuar login no Gier
Resource         ../1-Hooks/1-Principal.robot
Resource         ../2-PageElements/FluxosAlternativos/Login/Login.robot
Resource         ../2-PageElements/FluxosAlternativos/Login/EsqueciMinhaSenha.robot
Resource         ../2-PageElements/FluxosAlternativos/Espaço Fisico/EspaçoFisico.robot
Resource         ../2-PageElements/FluxosAlternativos/Login/Estrutura.robot
Resource         ../2-PageElements/FluxosAlternativos/Pessoa/CadastroPessoa.robot
Resource         ../2-PageElements/FluxosAlternativos/Pessoa/ConsultaPessoa.robot   
Resource         ../2-PageElements/FluxosAlternativos/Configurações Gerais/ConfiguracoesGerais.robot
Resource         ../2-PageElements/FluxosAlternativos/Matriz Curricular/MatrizCurricular.robot
Resource         ../2-PageElements/FluxosAlternativos/Gerir Lançamentos/GerirLancamentos.robot
Resource         ../2-PageElements/FluxosAlternativos/Calendario Escolar - Secretaria/CalendarioEscolarSecretatia.robot
Resource         ../2-PageElements/FluxosAlternativos/Vincular Matriz/VincularMatriz.robot
Resource         ../2-PageElements/FluxosAlternativos/Tipo Atividade Calendario/TipoAtividadeCalendario.robot
Resource         ../2-PageElements/FluxosAlternativos/Processo de Matrícula/ProcessodeMatricula.robot
Resource         ../2-PageElements/FluxosAlternativos/Programação de Processo/ProgramacaodeProcesso.robot
Resource         ../2-PageElements/FluxosAlternativos/Gerenciamento de Lista Piloto/GerenciamentoDeListaPiloto.robot
Resource         ../2-PageElements/FluxosAlternativos/Relatorios/RelacaoDeAlunosComNecessidadesEspeciais.robot
Resource         ../2-PageElements/FluxosAlternativos/Professor/Professor.robot
Resource         ../2-PageElements/FluxosAlternativos/Competências/Competencias.robot
Resource         ../2-PageElements/FluxosAlternativos/Escola Autrorizada/EscolaAutorizada.robot
Resource         ../2-PageElements/FluxosAlternativos/Turmas/Turmas.robot
Resource         ../2-PageElements/FluxosAlternativos/Alunos/Alunos.robot
Resource         ../2-PageElements/FluxosAlternativos/Relatorios/ListaPiloto.robot
Resource         ../2-PageElements/FluxosAlternativos/Relatorios/RelacaoDeAlunosMatriculados.robot
Resource         ../2-PageElements/FluxosAlternativos/Escola/Escola.robot
Resource         ../2-PageElements/FluxosAlternativos/Configuração de Registro de Aula/ConfiguraçãoDeRegistroDeAula.robot
Resource         ../2-PageElements/FluxosAlternativos/Processo de Transferência/ProcessoDeTransferência.robot
# Resource         ../2-PageElements/FluxosAlternativos/Cadastro de Biblioteca/CadastroDeBiblioteca.robot
Resource         ../2-PageElements/FluxosAlternativos/Controle Diário de Frequência/ControleDiarioDeFrequencia.robot
Resource         ../2-PageElements/FluxosAlternativos/Relatorios/RelatorioAtestadoDeEscolaridade.robot
Resource         ../2-PageElements/FluxosAlternativos/Motoristas/Motoristas.robot
Resource         ../2-PageElements/FluxosAlternativos/Relatorios/RelatorioListaPilotoRetrato.robot
Resource         ../2-PageElements/FluxosAlternativos/Grade de Aula/GradeDeAula.robot

Test Setup       Abrir o navegador
Test Teardown    Fechar o navegador

#robot -d ./3-TestesFluxoBasico/results ./3-TestesFluxoBasico/TesteDeVersaoNegativo.robot

*** Test Cases ***
Cenário 01: Acesso ao Sistema – Tela de Login
    [Documentation]    Esse teste verifica se é possível selecionar uma Estrutura
    ...    Com o usuário e senha especificados
    [Tags]    Seleção de Estrutura | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"	
    Entrar com as credenciais "gier@gieronline.com.br" e "100200"	
    Verificar se o sistema exibe a mensagem: Login e/ou senha inválido(s)
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"	
    Entrar com as credenciais "gieronline.com.br" e "1234567899"		
    Verificar se o sistema exibe a mensagem: Login e/ou senha inválido(s)
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"	
    Clicar em 'Esqueci minha Senha'    
    Clicar no Campo 'EMAIL' e Preencher o Valor "teste@teste.com.br"
    Verificar se o sistema exibe a mensagem: Informe um CPF válido! 	
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"	
    Clicar em 'Esqueci minha Senha' 	
    Clicar no Campo 'CPF' e Preencher o Valor "41316137864"	
    Verificar se o sistema exibe a mensagem: Informe um email válido! 
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"	
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"	
    Informar a Estrutura MMMMMM
    Verificar se o sistema exibe a mensagem: Não há registros com o argumento pesquisado.   

Cenário 02: Funcionalidade Espaço Físico – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Espaço Físico - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Estrutura"
    Entrar na funcionalidade "Espaço Físico"
    Em Espaço Fisico, clicar no botão "Funcionamento"      
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Adicionar  
    Clicar em OK no Modal
    Em Turno, selecionar "MANHÃ"
    Clicar em Adicionar 
    Clicar em OK no Modal 
    Em Horário de Funcionamento Início, inserir o valor "04:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Em Horário de Funcionamento Fim, inserir o valor "03:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Em Horário de Funcionamento Início, inserir o valor "00:00"
    Em Horário de Funcionamento Fim, inserir o valor "00:00"
    Clicar em Adicionar 
    Clicar em OK no Modal
    Em Turno, selecionar "MANHÃ"
    Em Horário de Funcionamento Início, inserir o valor "00:00"
    Em Horário de Funcionamento Fim, inserir o valor "00:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Clicar em Voltar
    Em Espaço Fisíco, em Estrutura clicar em "Secretaria de Educação de Cotia"
    Em Espaço Fisico, clicar no botão "Funcionamento"      
    Em Ano Letivo, selecionar o ano corrente
    Em Turno, selecionar "MANHÃ"
    Em Horário de Funcionamento Início, inserir o valor "00:00"
    Em Horário de Funcionamento Fim, inserir o valor "18:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Clicar em Voltar
    Em Espaço Fisíco, em Estrutura clicar em "Secretaria de Educação de Cotia"
    Em Espaço Fisíco, em Estrutura selecionar EM JORNALISTA MARIA DO CARMO DE ALMEIDA
    Em Espaço Fisico, clicar no botão "Funcionamento" 
    Em Ano Letivo, selecionar o ano corrente
    Em Turno, selecionar "MANHÃ"
    Em Horário de Funcionamento Início, inserir o valor "00:00"
    Em Horário de Funcionamento Fim, inserir o valor "18:00"
    Clicar em Adicionar
    Clicar em OK no Modal
    Clicar em Voltar
    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SL"    
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA TESTE AUTOMAÇÃO NEGATIVO UM"
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "01"
    Clicar em Salvar 
    Clicar em OK no Modal
    Clicar no botão "Adicionar Estrutura Abaixo"
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Sigla, inserir "SL"    
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Nome da Estrutura, inserir "SALA TESTE AUTOMAÇÃO NEGATIVO DOIS"
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Adicionar Nova Estrutura, Em Número da Sala inserir "02"
    Clicar em Salvar 
    Clicar em OK no Modal

Cenário 03: Cadastro de Pessoa - Escola
    [Documentation]    Esse teste verifica se é possível Cadastrar uma Pessoa
    [Tags]    Cadastrar uma Pessoa | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "CE ATALAIA" e selecionar o primeiro resultado   
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Pessoa"
    Selecionar o botão 'Cadastrar' 
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: NOME
    Clicar em OK no Modal
    Clicar no campo 'Nome' e digitar o valor "Teste Pessoa Versão"
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: SEXO
    Clicar em OK no Modal
    Clicar no campo 'Sexo' e selecionar a opção "FEMININO"
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: OS CAMPOS A SEGUIR SÃO DE PREENCHIMENTO OBRIGATÓRIO: DADOS PESSOAIS: DATA DE NASCIMENTO
    Clicar em OK no Modal
    Clicar no campo 'Data de Nascimento' e digitar o valor "24/04/2015"   
    Clicar no 'Botão Salvar'
    Clicar em OK no Modal
    Clicar em OK no Modal
    Clicar em OK no Modal
    Clicar em OK no Modal
    Clicar em OK no Modal
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: "Preencha o campo filiação, cônjuge e outros parentes para efetuar o cadastro."
    Clicar em OK no Modal
    Em Cadastro de Pessoa, em Vínculos de Parentesco, inserir o Nome "Teste"
    Em Cadastro de Pessoa, em Vínculos de Parentesco, inserir a Data de Nascimento "01/05/1966"
    Fechar o modal de calendário
    Em Cadastro de Pessoa, em Vínculos de Parentesco, clicar em Pesquisar
    Em Cadastro Rapido de Pessoa, clicar em Sim no Modal
    Em Cadastro Rapido de Pessoa, em Nome, inserir um nome aleatório
    Em Cadastro Rapido de Pessoa, em Data de Nascimento, inserir "01/05/1996"
    Fechar o modal de calendário
    Em Cadastro Rapido de Pessoa, em Sexo, selecionar "Masculino"
    Em Cadastro Rapido de Pessoa, em CPF, inserir um CPF válido
    Em Cadastro Rapido de Pessoa, clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso."
    Clicar em OK no Modal
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: "Preencha o campo filiação, cônjuge e outros parentes para efetuar o cadastro."
    Clicar em OK no Modal
    Em Cadastro de Pessoa, em Grau de Parentesco, selecionar "Mãe"
    Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Responsável Legal
    Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Responsável Principal
    Em Cadastro de Pessoa, em Grau de Parentesco, clicar em Inserir Parente
    Clicar no 'Botão Salvar'
    Visualizar a mensagem: CORREIO ELETRÔNICO INVÁLIDO 
    Clicar em OK no Modal
    Clicar no Campo 'Correio Eletrônico' e digitar o Valor "testeseQualidade@teste.com.br"

Cenário 04: Consultar Pessoa – Escola
    [Documentation]    Esse teste verifica se é possível Consultar uma Pessoa
    [Tags]             Pessoa/ Consulta | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "CE ATALAIA" e selecionar o primeiro resultado
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Pessoa"
    Clicar no Botão para "Pesquisar"
    Visualizar a mensagem: OBRIGATÓRIO PREENCHER NOME E SOBRENOME OU NOME E DATA DE NASCIMENTO.
    Clicar em OK no Modal
    Clicar no campo de pesquisa 'Nome' e preencher o valor "TESTE INVÁLIDO"    
    Clicar no Botão para "Pesquisar"
    Visualizar a mensagem: NENHUM REGISTRO FOI ENCONTRADO.      
    Clicar em OK no Modal
    Clicar no tipo de Pesquisa e selecionar o tipo "CORREIO ELETRÔNICO"
    Clicar no campo de pesquisa 'Correio Eletrônico' e preencher o valor "TESTE@INVÁLIDO"    
    Clicar no Botão para "Pesquisar"
    Visualizar a mensagem: INFORME UM CORREIO ELETRÔNICO VÁLIDO.
    Clicar em OK no Modal
    Clicar no tipo de Pesquisa e selecionar o tipo "CORREIO ELETRÔNICO"
    Clicar no Botão para "Pesquisar"
    Visualizar a mensagem: INFORME UM CORREIO ELETRÔNICO VÁLIDO. 


Cenário 05: Funcionalidade Configuração de Registro de Aula - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, de uma Configuração de Registro de Aula 
    [Tags]             Configuração de Registro de Aula | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Pedagógico"
    Entrar na Funcionalidade "Configuração de Registro de Aula"
    Clicar em Cadastrar 
    Clicar em Salvar
    Visualizar a mensagem: "Selecione o campo etapa/modalidade para finalizar a configuração de registro de aula"
    Clicar em OK no Modal
    Em Configuração de Registro de Aula, em Etapa/Modalidade, selecionar "Ensino Fundamental" 
    Clicar em Salvar
    Visualizar a mensagem: "Selecione o campo layout para finalizar a configuração de registro de aula"
    Clicar em OK no Modal
    Em Configuração de Registro de Aula, em Layout de Registro de Aula, selecionar "DATA DA AULA, CICLO, COMPONENTE CURRICULAR, UNIDADE TEMÁTICA, OBJETOS DE CONHECIMENTO, HABILIDADES, DESCRIÇÃO DAS ATIVIDADES"
    Clicar em Salvar
    Visualizar a mensagem: "Já existe uma configuração do registro de aula para a etapa/modalidade selecionada dentro do ano letivo"
    Clicar em OK no Modal


Cenário 06: Funcionalidade Processo de Transferencia - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, de um Processo de Transferencia
    [Tags]             Processo de Tranferência | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "Processo Transferência"
    Clicar em Cadastrar
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"   
    Clicar em Ok no modal
    Em Processo de Transferência, em Descrição, inserir "TESTE TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO"      
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Ano Letivo, selecionar o ano corrente 
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Exige Renovação, selecionar "Não"
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Tipo de Estabelecimento de Origem, selecionar "TODOS"
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Esfera Administrativa de Origem, selecionar "Municipal"
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Etapa/Modalidade de Origem, selecionar "Educação Infantil"                                         
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, Curso de Origem, selecionar "Berçario"  
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"    
    Clicar em Ok no modal
    Em Processo de Transferência, em Esfera Administrativa de Destino, selecionar "Municipal"    
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Etapa/Modalidade de Destino, selecionar "Educação Infantil"     
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, Curso de Destino, selecionar "Berçario"  
    Clicar em Incluir
    Visualizar a mensagem: "Preencha os campos de Origem e Destino do Critério"
    Clicar em Ok no modal
    Em Processo de Transferência, em Tipo de Transferência, selecionar "Entre anos letivos"
    Clicar em Incluir   
    Clicar em Ok no modal
    Em Processo de Transferência, em Permite Transferência por Excedência, selecionar "Não"
    Clicar em Incluir
    Clicar em Salvar
    Clicar em Ok no modal
    Em Processo de Transferência, em Descrição, inserir "TESTE TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO" 
    Clicar em Pesquisar

    Em Processo de Tranferência Clicar em Ações e Editar 
    Em Processo de Transferência, em Descrição, inserir "TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO" 
    Em Processo de Transferência, em Tipo de Estabelecimento de Origem, selecionar "TODOS" 
    Em Processo de Transferência, em Esfera Administrativa de Origem, selecionar "Municipal"
    Em Processo de Transferência, em Etapa/Modalidade de Origem, selecionar "Educação Infantil"  
    Em Processo de Transferência, Curso de Destino, selecionar "Berçario" 
    Em Processo de Transferência, em Tipo de Estabelecimento de Destino, selecionar "TODOS"
    Em Processo de Transferência, em Esfera Administrativa de Destino, selecionar "Municipal" 
    Em Processo de Transferência, em Etapa/Modalidade de Destino, selecionar "Educação Infantil"
    Em Processo de Transferência, Curso de Destino, selecionar "Berçario"  
    Em Processo de Transferência, em Tipo de Transferência, selecionar "Entre anos letivos"
    Clicar em Salvar 
    Visualizar a mensagem: "Processo Atualizado com Sucesso."
    Clicar em Ok no modal
    Clicar em Ok no modal    

    Em Processo de Transferência, em Descrição, inserir "TRANSFERÊNCIA AUTOMAÇÃO NEGATIVO" 
    Clicar em Pesquisar
    Em Processo de Tranferência Clicar em Ações e Excluir  
    Visualizar a mensagem: "Deseja excluir o registro selecionado?"
    Clicar em Sim no Modal            
    Visualizar a mensagem: "Nenhum registro foi encontrado."
    Clicar em OK no Modal

Cenário 07: Configurações Gerais – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar as confirações nas Configurações Gerais
    [Tags]             Pessoa - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Painel de Configurações"
    Entrar na funcionalidade "Configurações Gerais"
    Em Configurações Gerais, Clicar em Inserir
    Clicar em OK no Modal
    Em Configurações Gerais, Em Tipo de Turma, selecionar "Multisseriada"
    Em Configurações Gerais, Clicar em Inserir
    Clicar em OK no Modal
    Em Configurações Gerais, Em Modelo, inserir "TesteAutomação"
    Em Configurações Gerais, Clicar em Inserir
    Visualizar a mensagem: "O modelo não esta no formato correto"
    Clicar em OK no Modal
    Clicar em Limpar
    Em Configurações Gerais, Em Modelo, inserir "BI/II MULTI @ TURMA-@PERIODO"
    Em Configurações Gerais, Clicar em Inserir
    Visualizar a mensagem: "Já existe o modelo de código cadastrado para essa etapa e curso."
    Clicar em OK no Modal

Cenário 08: Funcionalidade Matriz Curricular Fundamental - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Pessoa - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado    
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular"
    Clicar em Cadastrar    
    Clicar em Salvar
    Visualizar a mensagem: "Informe a data Valida De."
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo corrente
    Clicar em Salvar
    Visualizar a mensagem: "Informe a data Valida Até."
    Clicar em OK no Modal
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo corrente
    Clicar em Salvar
    Visualizar a mensagem: "Informe o Nome da Matriz Curricular."
    Clicar em OK no Modal
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "EF CICLO I - 1º ANO AUTOMACAO NEGATIVO"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Etapa/Modalidade."
    Clicar em OK no Modal
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Clicar em Salvar
    Visualizar a mensagem: "Informe o Curso."
    Clicar em OK no Modal
    Na Matriz Curricular, em Curso, selecionar "Ensino Fundamental"
    Clicar em Salvar
    Visualizar a mensagem: "Informe o Ciclo."
    Clicar em OK no Modal
    Na Matriz Curricular, em Ciclo, selecionar "1º Ano"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Grade Horária por Componente Curricular."
    Clicar em OK no Modal
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Sim"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Inscrição por Componente Curricular."
    Clicar em OK no Modal
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Sim"
    Clicar em Salvar
    Visualizar a mensagem: "Informe o Período de Avaliação."
    Clicar em OK no Modal
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Clicar em Salvar
    Visualizar a mensagem: "Informe o tipo de conceito para calculo de nota da matriz."
    Clicar em OK no Modal
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0,00 a 10,00"
    Clicar em Salvar
    Visualizar a mensagem: "Por favor, informar formato de grade horária."
    Clicar em OK no Modal
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Descrição do Conceito Final com Pelo menos 3 Letras."
    Clicar em OK no Modal
    Na Matriz Curricular, em Conceito Final, digitar "N.F."
    Clicar em Salvar
    Visualizar a mensagem: "Informe a quantidade de Componentes para Retenção."
    Clicar em OK no Modal
    Na Matriz Curricular, em Comp. x Retenção, digitar "3"
    Clicar em Salvar
    Visualizar a mensagem: "Informe o conceito mínimo para aprovação por componente para unidade letiva."
    Clicar em OK no Modal
    Na Matriz Curricular, em Conceito Mínimo, digitar "5"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "0"
    Clicar em Salvar
    Clicar em OK no Modal
    Na Matriz Curricular, em Descrição Aprovado, digitar "Promovido"
    Na Matriz Curricular, em Descrição Reprovado, digitar "Retido"
    Na Matriz Curricular, em Frequência Mínima é utilizada para Aprovar/Reprovar no Componente Curricular? Selecionar "Sim"    
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Presença"    
    Clicar em Salvar
    Visualizar a mensagem: "Informe a frequência mínima."
    Clicar em OK no Modal
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Clicar em Salvar
    Visualizar a mensagem: "Informe as semanas de vigência da Matriz."
    Clicar em OK no Modal
    Na Matriz Curricular, em Semanas, digitar "35"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Sigla para presença da Matriz."
    Clicar em OK no Modal
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a Sigla para falta da Matriz."
    Clicar em OK no Modal
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Clicar em Salvar
    Visualizar a mensagem: "É necessário vincular ao menos um Componente Curricular a essa Matriz."
    Clicar em OK no Modal
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Falta Global"  
    Clicar em Adicionar
    Visualizar a mensagem: "Informe o Componente Curricular."
    Clicar em OK no Modal
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento de Linguagem"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe a quantidade de aulas semanais."
    Clicar em OK no Modal
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "Língua Portuguesa"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe a quantidade de aulas semanais."
    Clicar em OK no Modal
    Na Matriz Curricular, em Aulas Semanais, digitar "5"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe a quantidade de aulas obrigatórias por dia."
    Clicar em OK no Modal
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "6"
    Clicar em Adicionar
    Visualizar a mensagem: "A quantidade de aulas obrigatórias diárias não pode ser maior que a quantidade de aulas semanal."
    Clicar em OK no Modal
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe se a Componente Curricular deverá calcular faltas no fechamento final."
    Clicar em OK no Modal
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe se a Componente Curricular deverá utilizar oficina."
    Clicar em OK no Modal
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe se a Componente Curricular deverá calcular notas no fechamento final."
    Clicar em OK no Modal
    Na Matriz Curricular, em Tipo de Conceito, selecionar "0,00 a 10,00"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Clicar em Adicionar
    Na Matriz Curricular, em Componente Curricular, clicar em ações
    Na Matriz Curricular, em ações, clicar na ação Excluir    
    Clicar em Adicionar
    Visualizar a mensagem: "Informe o Tipo de Frequência do painel: Componentes da Matriz Curricular. "
    Clicar em OK no Modal
    Clicar em Salvar
    Visualizar a mensagem: "É necessário vincular ao menos um Componente Curricular a essa Matriz."    

Cenário 09: Gerir Lançamentos – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e exclusão do Gerir Lançamentos
    [Tags]             Pessoa - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Configuração"
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerir Lançamentos"
    Em Ano Letivo, selecionar o ano seguinte ao corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Etapa/Modalidade, selecionar "Educação Infantil"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Unidade Letiva, selecionar "1º Bimestre"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal 
    Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano seguinte ao corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente    
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Avaliações De, inserir ano seguinte ao corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    # Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano seguinte ao corrente
    # Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente
    # Em Gerir Lançamentos, em Período das Avaliações De, inserir ano seguinte ao corrente
    # Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano seguinte ao corrente 
    # Clicar em Efetuar Lançamento 
    # Clicar em OK no Modal
    Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano anterior ao corrente
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano anterior ao corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Avaliações De, inserir ano anterior ao corrente
    Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano seguinte ao corrente 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Avaliações De, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano anterior ao corrente
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Inicio Unidade Letiva, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Fim Unidade Letiva, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Avaliações De, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Avaliações De, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Avaliações Até, inserir "00/00/0000" 
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Avaliações Até, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Notas/Conceitos Finais De, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Notas/Conceitos Finais De, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período das Notas/Conceitos Finais Até, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período das Notas/Conceitos Finais Até, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Período da Lista Piloto De, inserir "00/00/0000"
    Clicar em Efetuar Lançamento    
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período da Lista Piloto De, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, Período da Lista Piloto Até, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal
    Em Gerir Lançamentos, em Período da Lista Piloto Até, inserir ano seguinte ao corrente
    Em Gerir Lançamentos, em Data Base Idade Matrícula, inserir "00/00/0000"
    Clicar em Efetuar Lançamento
    Clicar em OK no Modal

Cenário 10: Funcionalidade Escola
    [Documentation]    Esse teste verifica se é possível Visualizar e Editar uma Escola criada
    [Tags]             Escola - Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Escola"
    Clicar em Cadastrar
    Clicar em Salvar
    Visualizar a mensagem: "Informe o CEP ou identifique a ausência do mesmo!"
    Clicar em OK no Modal
    Clicar em Não possui CEP  
    Clicar em Salvar
    Visualizar a mensagem: "Selecione uma UF!"   
    Clicar em OK no Modal
    Clicar em Não possui CEP
    Em Escola, em campo CEP, inserir o CEP 
    Clicar em Salvar
    Visualizar a mensagem: "Informe o número do endereço ou indique a ausência do mesmo!"
    Clicar em OK no Modal
    Em Escola, em campo Número, inserir o número     
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Tipo de Estabelecimento, selecionar "TODOS"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Esfera, selecionar "Municipal"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Razão Social, inserir "RAZÃO SOCIAL AUTOMAÇÃO NEGATIVO"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Nome da Escola, inserir "ESCOLA AUTOMAÇÃO NEGATIVO"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Sigla, inserir "EAN"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, clicar em Incluir correio eletrônico
    Visualizar a mensagem: "Informe um email válido."
    Clicar em OK no Modal
    Em Escola, em Correio Eletônico, inserir "testeautomacaonegativo"    
    Em Escola, clicar em Incluir correio eletrônico
    Visualizar a mensagem: "Informe um email válido."
    Clicar em OK no Modal
    Em Escola, em Correio Eletônico, inserir "testeautomacaonegativo@teste.com.br"        
    Em Escola, clicar em Incluir correio eletrônico
    Em Escola, clicar em Adicionar Número
    Visualizar a mensagem: "Selecione o tipo do telefone"
    Clicar em OK no Modal
    Em Escola, em Tipo do Telefone, selecionar "Comercial"
    Em Escola, clicar em Adicionar Número
    Visualizar a mensagem: "Informe o DDD"
    Clicar em OK no Modal
    Em Escola, em DDD, inseirir "00"
    Em Escola, clicar em Adicionar Número
    Visualizar a mensagem: "Informe o Telefone"
    Clicar em OK no Modal
    Em Escola, em Telefone, inserir "0000-0000"
    Em Escola, clicar em Adicionar Número
    Em Escola, clicar em Adiconar Redes Sociais 
    Visualizar a mensagem: "Selecione o tipo da Rede Social"
    Clicar em OK no Modal
    Em Escola, em Tipo de Rede Social, selecionar "Site"
    Em Escola, clicar em Adiconar Redes Sociais 
    Visualizar a mensagem: "Informe o Link da Rede Social"
    Clicar em OK no Modal
    Em Escola, em Link da Rede Social, inserir "www.teste.com.br"    
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."
    Clicar em OK no Modal
    Em Escola, em Região Geográfica, selecionar "COTIA"
    Clicar em Salvar
    Visualizar a mensagem: "Existem campos de preenchimento obrigatório não preenchidos."    
    Clicar em OK no Modal

Cenário 11: Funcionalidade Calendário - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição e
    ...                visualização de um calendário na Secretaria
    [Tags]             Pessoa - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão"
    Entrar na Funcionalidade "Calendário Escolar"
    Clicar em Cadastrar
    Clicar em Inserir
    Visualizar a mensagem: "Informe o início da atividade"
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano seguinte ao corrente
    Em Calendario Escolar, no campo Data de Inicio, informar uma data do ano letivo seguinte ao corrente    
    Em Calendario Escolar, no campo Data de Fim, informar uma data do ano letivo seguinte ao corrente  
    Em Calendario Escolar, clicar no botão Calcular Dias 
    Clicar em Inserir
    Visualizar a mensagem: "Informe o início da atividade"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo corrente
    Clicar em Inserir
    Visualizar a mensagem: "Informe o fim da atividade"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo corrente     
    Clicar em Inserir
    Visualizar a mensagem: "Informe o nome da atividade"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Nome da Atividade, informar "Teste Qa Automação"
    Clicar em Inserir
    Visualizar a mensagem: "Informe a descrição"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Descrição, informar "Não Letivo Automação"   
    Clicar em Inserir
    Visualizar a mensagem: "Informe se o Dia é Letivo"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"
    Clicar em Inserir
    Visualizar a mensagem: "Informe o nome da atividade"
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Nome da Atividade, informar "Teste Qa Automação"
    Clicar em Inserir
    Visualizar a mensagem: "A data de início da atividade não pode ser menor que a data de vigência do calendário."
    Clicar em OK no Modal    
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo seguinte ao corrente        
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data do ano letivo seguinte ao corrente    
    Clicar em Inserir
    Visualizar a mensagem: "Informe o tipo de atividade"
    Clicar em OK no Modal  
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"   
    Em Calendario Escolar, no campo Nome, inserir "CALENDÁRIO OFICIAL FUNDAMENTAL #AUTOMAÇÃO"      
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"    
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"    
    Em Calendario Escolar, no campo Detalhes da Justificativa, informar "CALENDÁRIO OFICIAL FUNDAMENTAL [MANHÃ/ TARDE/ NOITE] AUTOMAÇÃO"
    Em Calendario Escolar, no campo Etapa/Modalidade, selecionar "Ensino Fundamental"    
    Em Calendario Escolar, no campo Tipo de Estabelecimento, selecionar a opção "TODOS"
    Em Calendario Escolar, no campo Resolução, informar "Resolução Calendário Fundamental"  
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo" 
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "AVALIAÇÃO"  
    Clicar em Inserir
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Selecione"  
    Clicar em Salvar
    Clicar em OK no Modal
    Em Calendario Escolar, em Tipo de Calendario, selecionar "Pedagógico"
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Selecione"    
    Clicar em Salvar
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Modelo do Calendário, selecionar "Padrão Nacional"  
    Clicar em Salvar
    Clicar em OK no Modal
    Em Calendario Escolar, no campo Justificativa, selecionar "Determinação Municipal"     
    Clicar em Inserir
    Visualizar a mensagem: "Informe o início da atividade"
    Clicar em OK no Modal  
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data inválida do ano letivo seguinte ao corrente
    Em Calendario Escolar, no campo Fim da Atividade, informar uma data inválida do ano letivo seguinte ao corrente           
    Em Calendario Escolar, no campo Dia Letivo, selecionar a opção "Não Letivo"    
    Em Calendario Escolar, no campo Tipo de Atividade, selecionar a opção "AVALIAÇÃO DA UNIDADE ESCOLAR"    
    Em Calendario Escolar, no campo Descrição, informar "Não Letivo Automação"
    Clicar em Inserir
    Visualizar a mensagem: "Data de início da atividade inválida"
    Clicar em OK no Modal 
    Em Calendario Escolar, no campo Inicio da Atividade, informar uma data do ano letivo seguinte ao corrente
    Clicar em Inserir
    Visualizar a mensagem: "Data de fim da atividade inválida"
    Clicar em OK no Modal 

Cenário 12: Funcionalidade Vincular Matriz a Escola – Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro, edição, 
    ...                visualização e desativação de uma pessoa na Secretaria
    [Tags]             Pessoa - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Matriz Curricular" 
    Clicar em Cadastrar        
    Em Ano Letivo, selecionar o ano seguinte ao corrente
    Na Matriz Curricular, em valida de, inserir uma data do ano letivo seguinte ao corrente            
    Na Matriz Curricular, em valida ate, inserir uma data do ano letivo seguinte corrente    
    Na Matriz Curricular, em Nome da Matriz Curricular, digitar "EF CICLO I - 1º ANO AUTOMACAO"
    Na Matriz Curricular, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Na Matriz Curricular, em Curso, selecionar "Ensino Fundamental"
    Na Matriz Curricular, em Ciclo, selecionar "1º Ano"
    Na Matriz Curricular, em Progressão Parcial, selecionar "Não"
    Na Matriz Curricular, em Grade Horária por Componente Curricular, selecionar "Sim"
    Na Matriz Curricular, em Inscrição por Componente Curricular, selecionar "Sim"
    Na Matriz Curricular, em Periodo de Avaliação, selecionar "Unidade Letiva"
    Na Matriz Curricular, em Tipo de Avaliação, selecionar "0,00 a 10,00"
    Na Matriz Curricular, em Dias Posteriores, digitar "0"
    Na Matriz Curricular, em Formato da Grade Horária, selecionar "Grade Semanal"
    Na Matriz Curricular, em Conceito Final, digitar "N.F."    
    Na Matriz Curricular, em Comp. x Retenção, digitar "3"
    Na Matriz Curricular, em Conceito Mínimo, digitar "5"
    Na Matriz Curricular, em Conceito Mínimo Fechamento, digitar "0"
    Na Matriz Curricular, em Descrição Aprovado, digitar "Promovido"
    Na Matriz Curricular, em Descrição Reprovado, digitar "Retido"
    Na Matriz Curricular, em Frequência Mínima é utilizada para Aprovar/Reprovar no Componente Curricular? Selecionar "Sim"    
    Na Matriz Curricular, em Tipo de Frequência e faixas, selecionar "Presença"    
    Na Matriz Curricular, em Frequência Mínima, digitar "75"
    Na Matriz Curricular, em Semanas, digitar "35"
    Na Matriz Curricular, em Carga Horária, selecionar "Hora Aula"
    Na Matriz Curricular, em Sigla para Presença, digitar "P"
    Na Matriz Curricular, Sigla para Falta, digitar "F"
    Na Matriz Curricular, em Grupos de blocos para exibição no Prontuário do Aluno, em "Boletim Escolar" clicar no "Checkbox" 
    Na Matriz Curricular, em Defina em Tipo de Frequência, selecionar "Falta Global"        
    Na Matriz Curricular, em Âmbito de Experiência / Área de Conhecimento, selecionar "Conhecimento de Linguagem"
    Na Matriz Curricular, em Eixo de Trabalho / Eixo, selecionar "Língua Portuguesa"
    Na Matriz Curricular, em Ata de Resultados, selecionar "Sim"
    Na Matriz Curricular, em Aulas Semanais, digitar "10"
    Na Matriz Curricular, em Quantidade de Aulas Obrigatórias por Dia, digitar "0"
    Na Matriz Curricular, em Modular, selecionar "Não"
    Na Matriz Curricular, em Calcula Falta, selecionar "Sim"
    Na Matriz Curricular, em Utiliza Oficina, selecionar "Não"
    Na Matriz Curricular, em Tipo de Conceito, selecionar "0,00 a 10,00"
    Na Matriz Curricular, em Calcula Nota, selecionar "Sim"
    Na Matriz Curricular, em Fonte Atividade Produtivas, selecionar "Atividades Produtivas"
    Na Matriz Curricular, em Quantidade Mínima, digitar "3"
    Na Matriz Curricular, em Assimilação do Objeto de Conhecimento, selecionar "INATIVO"
    Na Matriz Curricular, em Utilização do Relatório Descritivo, selecionar "INATIVO"
    Clicar em Adicionar    
    Clicar em Salvar
    Visualizar a mensagem: "Cadastro efetuado com sucesso. Deseja cadastrar outra Matriz Curricular?"
    Clicar em Não no Modal

    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Vincular Matriz Curricular a Escola"
    Clicar em Limpar 
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe o Ano Letivo."
    Clicar em OK no Modal
    Em Vincular a Matriz, em Ano Letivo, selecionar o ano seguinte ao corrente    
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Clicar em Pesquisar
    Em Vincular Matriz, em selecione a Matriz Curricular para vincular a escola, clicar em EF CICLO I - 1º ANO AUTOMACAO"
    Clicar em Vincular
    Visualizar a mensagem: "Selecione pelo menos uma escola para vincular."
    Clicar em OK no Modal
    Clicar no CheckBox Todos 
    Clicar em Vincular

Cenário 13: Funcionalidade Tipo de Atividade - Calendario – Secretaria
    [Documentation]    Esse teste verifica se é possível criar um Tipo de Atividade que 
    ...                é utilizado pelo calendário 
    [Tags]             Tipo de Atividade - Calendario - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Tipo de Atividade"
    Clicar em Cadastrar
    Clicar em Salvar
    Em Tipo de Atividade, verificar se é exibido o alerta "Informe a Descrição."  
    Clicar em OK no Modal
    Em Tipo de Atividade, no campo Descrição, informar NEGATIVO AUTOMACAO    
    Clicar em Salvar
    Em Tipo de Atividade, verificar se é exibido o alerta "Informe uma Cor."
    Clicar em OK no Modal
    Em Tipo de Atividade, selecionar a opção "Rosa"    
    Clicar em Salvar
    Em Tipo de Atividade, verificar se é exibido o alerta "Informe as Modalidades e Tipos de Estabelecimento."
    Clicar em OK no Modal
    Em Tipo de Atividade, selecionar a informação: "Atividade Complementar"      
    Em Tipo de Atividade, no campo Quantidade Mínima, informar "20"    
    Clicar em Salvar
    Clicar em OK no Modal 


Cenário 14: Funcionalidade Grade de Aula - Escola
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                edição, consulta e exclusão de uma Grade de Aula
    [Tags]             Grade de Aula - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/" 
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão Escolar"
    Entrar na funcionalidade "Grade de Aula"
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Adicionar
    Visualizar a mensagem: "Informe uma Hora."
    Clicar em OK no Modal
    Em Grade de Aula, em Hora, inserir "08"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe uma Hora Correta."
    Clicar em OK no Modal
    Em Grade de Aula, em Hora, inserir "08:00"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe uma Hora."
    Clicar em OK no Modal
    Em Grade de Aula, em Horário Inicial, inserir "08" 
    Clicar em Adicionar
    Visualizar a mensagem: "Informe um Horário Válido para o campo Horário Inicial da Grade!"
    Clicar em OK no Modal
    Em Grade de Aula, em Horário Inicial, inserir "08:00" 
    Clicar em Adicionar
    Visualizar a mensagem: "Insira uma hora válida dentro do horário inicial e horário final da grade."
    Clicar em OK no Modal
    Em Grade de Aula, em Horário Final, inserir "12"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe um Horário Inicial menor que o Horário Final."
    Clicar em OK no Modal
    Em Grade de Aula, em Horário Final, inserir "12:00"
    Clicar em Adicionar
    Visualizar a mensagem: "Existem campos pendentes de preenchimento."
    Clicar em OK no Modal
    Em Grade de Aula, em Descrição, inserir "Grade Teste Automacao"
    Em Grade de Aula, em Formato, selecionar "Grade Semanal"
    Clicar em Adicionar
    Visualizar a mensagem: "Existem campos pendentes de preenchimento."
    Clicar em OK no Modal
    Em Grade de Aula , Em Período, selecionar "MANHÃ"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe um Tipo de Grade."
    Clicar em OK no Modal
    Em Grade de Aula, em Tipo, selecionar "AULA REGULAR"
    Clicar em Adicionar
    Visualizar a mensagem: "Informe uma Duração."
    Clicar em OK no Modal
    Em Grade de Aula, em Duração em Minutos, inserir "10"
    Clicar em Adicionar
    Visualizar a mensagem: "A duração inserida para o tipo de horário aula é inferior a 30 minutos, confirma a informação?"
    Clicar em Não no Modal

Cenário 15 - Funcionalidade Processo de Matrícula – Secretaria
    [Documentation]    Esse teste verifica se é possível criar um Processo de Matrícula 
    [Tags]             Processo de Matrícula - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "Processo de Matrícula"
    Em Ano Letivo, selecionar o ano seguinte ao corrente
    Clicar em Pesquisar
    Clicar em OK no Modal
    Clicar em Cadastrar
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Data Portaria, inserir uma data inválida       
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Data Portaria, inserir uma data do ano corrente    
    Clicar em Salvar 
    Clicar em OK no Modal                    
    Em Processo de Matrícula, em Portaria, inserir "Teste Processo de Matrícula Automação"
    Clicar em Salvar 
    Clicar em OK no Modal 
    Em Processo de Matrícula, em Iníc. Lanç.Vagas, inserir uma data inválida
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Iníc. Lanç.Vagas, inserir uma data do ano corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Fim Lanç. Vagas, inserir uma data inválida
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Fim Lanç Vagas, inserir ano anterior ao corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Fim Lanç. Vagas, inserir uma data do ano corrente
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Iníc. Pré-Matrícula, inserir uma data inválida
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Iníc. Pré-Matrícula, inserir uma data do ano corrente
    Em Processo de Matrícula, em Fim Pré-Matrícula, inserir uma data inválida
    Clicar em Salvar 
    Clicar em OK no Modal
    Em Processo de Matrícula, em Fim Pré-Matrícula, inserir uma data do ano corrente
    Em Processo de Matrícula, em Matrícula Excedente, selecionar "Sempre"
    Em Processo de Matrícula, Clicar em Adicionar
    Clicar em OK no Modal
    Em Processo de Matrícula, em Descrição, digitar a descrição "Teste Processo de Matrícula" 
    Em Processo de Matrícula, em Data Base Idade, inserir uma data inválida
    Clicar em Salvar 
    Clicar em OK no Modal 
    Em Processo de Matrícula, em Data Base Idade, inserir uma data do ano corrente

Cenário 16: Funcionalidade Programação de Processo – Secretaria
    [Documentation]     Esse teste verifica se é possível criar uma Programação de Processo
    [Tags]   Programação de Processo - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Configuração"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "Programação de Processo"
    Em Ano Letivo, selecionar o ano seguinte ao corrente
    Clicar em Pesquisar
    Clicar em OK no Modal
    Clicar em Cadastrar
    Em Ano Letivo, selecionar "Selecione"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Data Inicio, inserir uma data inválida    
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Data Inicio informar uma data do ano letivo corrente
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Data Fim, inserir uma data inválida    
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Data Fim, inserir ano anterior ao corrente
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Data Fim informar uma data do ano letivo corrente
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Dias da Semana Inserir "Todos"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Ambiente Utilizado selecionar "Gier"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Hora Inicio inserir "00"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Hora Inicio inserir "07:00"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Hora Fim inserir "00"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Hora Fim inserir "23:00"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Tipo de Processo selecionar "TRANSFERENCIA"
    Clicar em Inserir
    Clicar em OK no Modal
    Em Programação de Processo, em Processo selecionar "PROCESSO TRANFERÊNCIA MESMA REDE"
    Clicar em Inserir
    Clicar em OK no Modal

Cenário 17: Funcionalidade Gerenciamento de Lista Piloto - Secretaria
    [Documentation]    Esse teste verifica se é possível efetuar a consulta
    ...                E Edição do Gerenciamento da Lista Piloto   
    [Tags]              Gerenciamento de Lista Piloto - Secretaria | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Gerenciamento de Lista Piloto"
    Clicar em Pesquisar
    Visualizar a mensagem: "Selecione uma Etapa/Modalidade."
    Clicar em OK no Modal
    Em Ano Letivo, selecionar o ano corrente
    Em Gerenciamento de Lista Piloto, em Etapa/Modalidade selecionar "Ensino Fundamental"            
    Em Gerenciamento de Lista Piloto, em Agrupamento/Curso, selecionar "Ensino Fundamental"    
    Em Gerenciamento de Lista Piloto, em Ciclo, selecionar "1º Ano"
    Em Gerenciamento de Lista Piloto, em Escola, selecionar "EM MAISA APARECIDA RIBEIRO"        
    Clicar em Pesquisar
    Em Gerencimento de Lista Piloto, clicar em Abrir Listas
    Visualizar a mensagem: "É necessário selecionar uma turma para realizar a ação."
    Clicar em OK no Modal
    Clicar em Fechar
    Visualizar a mensagem: "É necessário selecionar uma turma para realizar a ação."
    Clicar em OK no Modal

Cenário 18: Funcionalidade Relação de Alunos com Necessidades Especiais - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relação de Alunos com Necessidades Especiais | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatorios de Gestão"
    Entrar na funcionalidade "Relação de Alunos com Necessidades Especiais"
    Clicar em Imprimir
    Visualizar a mensagem: "Selecione Escola para realizar a impressão"
    Clicar em OK no Modal

Cenário 19: Funcionalidade Professor – Secretaria
    [Documentation]    Esse teste verifica se é possível cadastrar
    ...                um professor    
    [Tags]             Professor - Secretaria | Fluxo Positivo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Gestão"
    Entrar na funcionalidade "Professor"
    Clicar em Cadastrar    
    Clicar em Pesquisar    
    Visualizar a mensagem: "Obrigatório preencher NOME e SOBRENOME ou NOME e DATA DE NASCIMENTO."
    Clicar em OK no Modal
    Clicar em Salvar
    Visualizar a mensagem: "É necessário vincular uma pessoa."
    Clicar em OK no Modal
    Em Professor, em Pesquisa, em Nome iserir "Professor Automação"    
    Clicar em Pesquisar
    Em Professor, em Pesquisar, selecionar o Professor Automação
    Clicar em Salvar
    Visualizar a mensagem: "É necessário vincular pelo menos uma disciplina."
    Clicar em OK no Modal

Cenário 20: Funcionalidade Competências - Secretaria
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
    Clicar em Aplicar
    Visualizar a mensagem: "Informe a Data Início"
    Clicar em OK no Modal
    Em Competências, em Início da Competência de Janeiro, inserir uma data do ano letivo corrente
    Em Competências, em Início do Período de Janeiro, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Visualizar a mensagem: "Informe a Data Fim"
    Clicar em OK no Modal
    Em Competências, em Fim da Competência de Janeiro, inserir uma data do ano letivo corrente
    Em Competências, em Fim do Período de Janeiro, inserir uma data do ano letivo corrente
    Clicar em Aplicar
    Clicar em Salvar
    Visualizar a mensagem: "Informe um nome para competência"
    Clicar em OK no Modal
    Em Nome do Período de Lançamento, digitar "TESTE NEGATIVO"
    Clicar em Salvar
    Visualizar a mensagem: "Não é permitido inconsistência entra as datas de início e fim de competência e período"
    Clicar em OK no Modal

Cenário 21: Funcionalidade - Escola Autorizada A Receber Matrícula
    [Documentation]    Esse teste efetua a configuração das escolas que
    ...                estão autorizadas a receber matrícula             
    [Tags]             Escola Autorizada A Receber Matrícula | Fluxo Negativo    
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"  
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Operação"
    Entrar no módulo "Gestão de Demandas"
    Entrar na funcionalidade "ESCOLA AUTORIZADA a RECEBER MATRÍCULA"
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe o Tipo de Estabelecimento."
    Clicar em OK no Modal
    Em Escola Autorizada A Receber Matrícula, em Tipo de Estabelecimento, selecionar "TODOS"       
    Em Escola Autorizada A Receber Matrícula, em Etapa/Modalidade, selecionar "Ensino Fundamental"
    Em campo Escola selecionar "CE ALLAN KARDEC"    
    Clicar em Pesquisar
    Em Escola Autorizada A Receber Matrícula, em Ano Letivo, selecionar "Selecione"
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe o Ano Letivo."
    Clicar em OK no Modal


Cenário 22 - Funcionalidade Cadastro de Turma – Regular
    [Documentation]    Esse teste verifica se é possível efetuar o
    ...                cadastro de uma turma Regular
    [Tags]             Cadastro de Turma | Fluxo Negativo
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
    Em Turma, selecionar a Turma "D"        
    Em Turma, selecionar o calendário "CALENDÁRIO OFICIAL FUNDAMENTAL #AUTOMAÇÃO [INTEGRAL / MANHÃ / TARDE]"     
    Em Turma, em Tipo da Turma para Sed, selecionar "PADRÃO"     
    Em Turma, em Grade de Aula, selecionar "EF - 07:00"       
    Em Turma, em Programa Curricular, selecionar "EF CICLO I - 1º ANO AUTOMACAO"
    Clicar em Salvar
    Visualizar a mensagem: "Selecione uma sala física para associar a Turma."
    Clicar em OK no Modal
    Em Turma, selecionar SALA TESTE AUTOMAÇÃO NEGATIVO UM 
    Clicar em Salvar          
    Visualizar a mensagem: "Informe a Proposta de Atendimento."
    Clicar em OK no Modal  
    Em Turma, em Proposta de Atendimento, inserir a quantidade "30" 
    Em Turma, em Professor Responsável, selecionar o primeiro professor da lista       
    Clicar em Salvar     

Cenário 23: Funcionalidade Matricular Estudante Regular - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a matrícula 
    ...                de uma pessoa em uma turma regular na escola
    [Tags]            Matricular Estudante Regular - Escola | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"  
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Alunos"
    Entrar na funcionalidade "Alunos"    
    Clicar no botão Nova Matrícula
    Em Ano Letivo, selecionar o ano corrente
    Em Matricular Aluno, em Busca Rápida, inserir "Ninguem Encontrado"    
    Clicar em Pesquisar
    Visualizar a mensagem: "Nenhum registro foi encontrado. Deseja Efetuar um cadastro completo?"
    Clicar em Sim no Modal
    Em Cadastro de Pessoa, no campo Nome, inserir o nome "Teste Aluno Automacao Negativo"    
    Em Cadastro de Pessoa, no campo Sexo, selecionar "Feminino"
    Em Cadastro de Pessoa, no campo Data de Nascimento, inserir a data "01/01/1990"   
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
    Em Etapa/Modalidade selecionar "Ensino Fundamental"
    Em Matricular Aluno, em Curso, selecionar "Ensino Fundamental"
    Em Turno, selecionar "MANHÃ"
    Em campo Ciclo selecionar "1º Ano"
    Em Matricular Aluno, Clicar na turma EF 1C-M
    Clicar no Botão Matricular Aluno 
    Visualizar a mensagem: "Selecione uma Turma para matricular o Aluno"
    Clicar em OK no Modal
    Clicar no Botão Matricular Aluno
    Visualizar a mensagem: "Selecione uma rede de origem para matrícular o Aluno"
    Clicar em OK no Modal
    Em Matricular Aluno, em Rede de Origem, selecionar "Municipal"
    Clicar no Botão Matricular Aluno
    Visualizar a mensagem: "Selecione um país de origem para matrícular o Aluno"
    Clicar em OK no Modal
    Em Matricular Aluno, em País de Origem, selecionar "Brasil"
    Clicar no Botão Matricular Aluno
    Clicar em Sim no Modal
    Clicar em Sim no Modal
    Clicar em Não no Modal    

Cenário 24: Funcionalidade Controle Diário de Frequência - Escola:
    [Documentation]    Esse teste verifica se é possível efetuar o cadastro
    ...                de Controle Diário de Frequência
    [Tags]             Controle Diário de Frequência | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"    
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Operação"
    Entrar no módulo "Pedagógico"
    Entrar na Funcionalidade "Controle Diário de Frequência"
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe a Etapa/Modalidade."    
    Clicar em OK no modal
    No controle de frequência, em Etapa/Modalidade, selecionar "Ensino Fundamental"  
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe o Professor."
    Clicar em OK no modal
    No controle de frequência, em Professor, selecionar "PROFESSOR AUTOMAÇÃO" 
    Clicar em Pesquisar
    Visualizar a mensagem: "Informe a Classe."
    Clicar em OK no modal
    No controle de frequência, em Turma, selecionar "EF 1C-M"   
    Clicar em Pesquisar

Cenário 25: Funcionalidade Lista Piloto Retrato - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Matricular Estudante Regular - Escola | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Lista Piloto (Retrato)"    
    Clicar em Imprimir
    Visualizar a mensagem: "Selecione Etapa/Modalidade para realizar a impressão"
    Clicar em OK no Modal
    Em Lista Piloto, em Etapa/Modalidade, selecionar Ensino Fundamental 
    Clicar em Imprimir
    Visualizar a mensagem: "Selecione Turma para realizar a impressão"
    Clicar em OK no Modal
    Em Lista Piloto, em Turma, selecionar EF 1C-M
    Clicar em Imprimir
    Em Lista Piloto, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros       

Cenário 26: Funcionalidade Relação de Alunos Matriculados - Secretaria
    [Documentation]    Esse teste verifica se é possível realizar a
    ...                visualização do relatório 
    [Tags]             Relação de Alunos Matriculados  | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Relação de Alunos Matriculados"
    Clicar em Imprimir
    Visualizar a mensagem: "Verifique se todos os filtros foram preenchidos"
    Clicar em OK no Modal
    Em Relação de Alunos Matriculados, em Escola, selecionar "CE BAIRRO DO SÃO MIGUEL"    
    Clicar em Imprimir
    Em Relação de Alunos Matriculados, em Imprimir, verificar se o relatório foi aberto sem erros

Cenário 27: Funcionalidade Atestado de Escolaridade - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Atestado de Escolaridade - Escola | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatorios de Alunos"
    Entrar na funcionalidade "Atestado de Escolaridade"  
    Clicar em Imprimir  
    Visualizar a mensagem: "Verifique se todos os filtros foram preenchidos"
    Clicar em OK no Modal
    Em Atestado de Escolaridade, em Turma, selecionar EF 1C-M
    Clicar em Imprimir  
    Visualizar a mensagem: "Verifique se todos os filtros foram preenchidos"
    Clicar em OK no Modal
    Em Atestado de Escolaridade, em Aluno, selecionar TESTE ALUNO AUTOMAÇÃO
    Clicar em Imprimir
    Em Atestado de Escolaridade, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros  

Cenário 28: Funcionalidade Motorista - Secretaria 
    [Documentation]    Esse teste verifica se é possivel realizar o 
    ...                Cadastro, ediçõ, visualização e exclusã de um Motorista
    [Tags]             Motorista - Secretaria| Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "SECRETARIA" e selecionar o primeiro resultado
    Verificar se aparece o texto "Operação"
    Entrar no módulo "Pessoas"
    Entrar na funcionalidade "Pessoa"
    Clicar em Cadastrar
    Verificar se aparece o texto "Cadastrar Pessoa"
    Para o Morotista, em Cadastro de Pessoa, no campo Nome, inserir o nome "MOTORISTA AUTOMAÇÃO NEGATIVO QA"    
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
    Clicar no campo CEP, inserir o CEP
    Clicar no campo Número, inserir o número
    Clicar em Incluir
    Clicar em Salvar
    Clicar em Não no Modal    

    Entrar no módulo "Transportes"
    Entrar na funcionalidade "Motoristas"    
    Clicar em Cadastrar 
    Clicar em Salvar
    Visualizar a mensagem: "É necessário selecionar uma pessoa."
    Clicar em OK no Modal
    Clicar em Pesquisar
    Visualizar a mensagem: "Obrigatório preencher NOME e SOBRENOME ou NOME e DATA DE NASCIMENTO."
    Clicar em OK no Modal
    Em Motorista, Em Busca Rápida, em Nome inserir "MOTORISTA AUTOMAÇÃO NEGATIVO QA"
    Em Motorista, Em Busca Rápida, em Data de nascimento inserir "24/04/1993"
    Clicar em Pesquisar
    Clicar em Salvar
    Visualizar a mensagem: "Informe o número da CNH."
    Clicar em OK no Modal
    Em Motorista, Em Dados do Motorista, em CNH, inserir "589746325"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a categoria da CNH."
    Clicar em OK no Modal
    Em Motorista, Em Categoria, inserir "B"
    Clicar em Salvar
    Visualizar a mensagem: "Informe a validade da Cnh."
    Clicar em OK no Modal
    Em Motorista, Em Validade, inserir uma data inválida "00/00/0000"
    Clicar em Salvar
    Visualizar a mensagem: "Informe uma Data de Validade válida."
    Clicar em OK no Modal
    Em Motorista, Em Validade, inserir uma data do ano letivo corrente 
    Clicar em Salvar
    Visualizar a mensagem: "Alteração efetuada com sucesso."
    Clicar em OK no Modal

Cenário 29: Funcionalidade Lista Piloto Retrato - Escola
    [Documentation]    Esse teste verifica se é possivel realizar a 
    ...                visualização do relatório através da escola 
    [Tags]            Matricular Estudante Regular - Escola | Fluxo Negativo
    Acessar o ambiente "http://ribeiraodasneves.qa.gier.intranet.local/"
    Entrar com as credenciais "gier@gieronline.com.br" e "123456789"
    Verificar se aparece o texto "Estrutura"
    Pesquisar "JORNALISTA MARIA" e selecionar o primeiro resultado
    Entrar no eixo "Gestão"
    Entrar no módulo "Relatórios de Gestão Escolar"
    Entrar na funcionalidade "Lista Piloto (Retrato)"   
    Clicar em Imprimir
    Visualizar a mensagem: "Selecione Etapa/Modalidade para realizar a impressão"
    Clicar em OK no Modal 
    Em Lista Piloto Retrato, em Etapa/Modalidade, selecionar Ensino Fundamental 
    Clicar em Imprimir
    Visualizar a mensagem: "Selecione Turma para realizar a impressão"
    Clicar em OK no Modal
    Em Lista Piloto Retrato, em Turma, selecionar EF 1C-M
    Clicar em Imprimir
    Em Lista Piloto Retrato, em Imprimir, verificar se o Relatório de Lista Piloto (Retrato) foi aberto sem erros   