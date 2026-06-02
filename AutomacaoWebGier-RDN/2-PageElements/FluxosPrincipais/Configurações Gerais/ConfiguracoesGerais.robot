*** Settings ***
Library    SeleniumLibrary
Library    String
Library    FakerLibrary     locale=pt_BR
Resource    ../../../1-Hooks/1-Principal.robot

*** Variables ***
${LimparCodigo}        cphContent_btnLimpar
${DadosResponsavel}    cphContent_lblCustomizadoResponsaveisRetirada
${botaoExcluirConfiracoesGerais}    cphContent_dtlConsulta_lnkExcluir_7

*** Keywords ***
Em Configurações Gerais, Em Modelo de Código de Turma - Customizar o Formato do Código?, selecionar "${customizarCodigo}"
   Clicar no campo com id "cphContent_rdlTipoCodificacaoTurma_1"

Em Configurações Gerais, Em Tipo de Turma, selecionar "${TipodeTurma}"
   Selecionar a option "${TipodeTurma}" no select/dropdown "cphContent_ddlTipoTurma"

Em Configurações Gerais, Em Etapa/Modalidade, selecionar "${etapaModalidade}"
   Selecionar a option "${etapaModalidade}" no select/dropdown "cphContent_ddlTiposEnsino"

Em Configurações Gerais, Em Cursos, selecionar "${Curso}"
   Selecionar a option "${Curso}" no select/dropdown "cphContent_ddlCursos"

Em Configurações Gerais, Em Modelo, inserir "${Modelo}"
    Input Text    cphContent_txModelo    ${Modelo}
Em Configurações Gerais, Em Dados Obrigatórios para Responsáveis pela Retirada de Alunos da Escola, selecionar "${DadosResponsavel}"
   Clicar no campo com id "cphContent_cblDadosRetirarAlunoEscola_0"
   Clicar no campo com id "cphContent_cblDadosRetirarAlunoEscola_1"
   Clicar no campo com id "cphContent_cblDadosRetirarAlunoEscola_2"
   Clicar no campo com id "cphContent_cblDadosRetirarAlunoEscola_3"

Em Configurações Gerais, Em Tipo de Ordenação de Lista Piloto/Elenco, selecionar "${DadoTipoOrdenacaosResponsavel}"
    Selecionar a option "${DadoTipoOrdenacaosResponsavel}" no select/dropdown "cphContent_ddlTipoOrdenacaoListaPiloto"
    Sleep    2


Em Configurações Gerais, Em Exige Validação da Grade Horária, selecionar "${ValidacaoGrade}"
   Selecionar a option "${ValidacaoGrade}" no select/dropdown "cphContent_ddlValidacaoGradeHoraria"
   Sleep    2

Em Configurações Gerais, Em Permite Cadastrar Atividades de Dias Letivos aos Fins de Semana, selecionar "${AttDiasLetivos}"
   Selecionar a option "${AttDiasLetivos}" no select/dropdown "cphContent_ddlCalendarioFimSemana"
   Sleep    2

Em Configurações Gerais, Em Exige Validação do Calendário, selecionar "${ValicaoCalendario}"
   Selecionar a option "${ValicaoCalendario}" no select/dropdown "cphContent_ddlCalendarioValida"
   Sleep    2

Em Configurações Gerais, Em Permite ao Calendário Escolar ultrapassar o ano calendário físico, Selecionar "${ValicaoCalendario}"
   Selecionar a option "${ValicaoCalendario}" no select/dropdown "cphContent_ddlCalendarioPluriAnual"
   Sleep    2

Em Configurações Gerais, Em Tipos de Conceito, selecionar "${TiposConceito}"
   Selecionar a option "${TiposConceito}" no select/dropdown "cphContent_ddlGradeHorariaPorComponente"
   Sleep    2

Em Configurações Gerais, Em Regra de Arredondamento, selecionar "${RegraArredondamento}"
   Selecionar a option "${RegraArredondamento}" no select/dropdown "cphContent_ddlRegraArredondamento"
   Sleep    2

Em Configurações Gerais, Em Aplicar a Matrícula Suplementar Quando, selecionar "${MatriculaSuplemnetar}"
   Selecionar a option "${MatriculaSuplemnetar}" no select/dropdown "cphContent_ddlMatriculaSuplementar"
   Sleep    2
   
Em Configurações Gerais, Em Habilitar o Campo Unidade Temática, selecionar "${CampoUnidadeTematica}"
   Selecionar a option "${CampoUnidadeTematica}" no select/dropdown "cphContent_ddlUnidadeTematica"
   Sleep    2

Em Configurações Gerais, Clicar em Limpar
   Wait Until Element Is Visible    ${LimparCodigo}
    Execute JavaScript  document.getElementById("${LimparCodigo}").click(); 
    Aguardar tela de carregamento

Em Configurações Gerais, selecionar o botão "Excluir"
    Execute JavaScript    document.getElementById("${botaoExcluirConfiracoesGerais}").click();