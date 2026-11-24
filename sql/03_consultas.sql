-- =====================================================================
-- PROJETO FINAL A3 - BANCO DE DADOS
-- Sistema de Gestão de Funcionários - NovaTech Soluções Ltda.
-- Arquivo 03: Consultas SQL (17 consultas)
-- =====================================================================

USE gestao_funcionarios;

-- =====================================================================
-- CONSULTAS SIMPLES (5)
-- =====================================================================

-- S1: Lista de funcionários ativos em ordem alfabética
SELECT id_funcionario, nome, email, data_admissao
  FROM funcionario
 WHERE status = 'ATIVO'
 ORDER BY nome;

-- S2: Funcionários admitidos a partir de 2022
SELECT nome, data_admissao
  FROM funcionario
 WHERE data_admissao >= '2022-01-01'
 ORDER BY data_admissao;

-- S3: Funcionários com salário entre R$ 3.000 e R$ 6.000, do maior para o menor
SELECT nome, salario
  FROM funcionario
 WHERE salario BETWEEN 3000 AND 6000
 ORDER BY salario DESC;

-- S4: Projetos ainda em andamento (sem data de término)
SELECT nome, data_inicio, orcamento
  FROM projeto
 WHERE data_fim IS NULL
 ORDER BY data_inicio;

-- S5: Cargos cujo teto salarial é maior que R$ 7.000
SELECT titulo, nivel, salario_minimo, salario_maximo
  FROM cargo
 WHERE salario_maximo > 7000
 ORDER BY salario_maximo DESC;

-- =====================================================================
-- CONSULTAS COM JOIN (5)
-- =====================================================================

-- J1: Funcionários com seu cargo e departamento
SELECT f.nome      AS funcionario,
       c.titulo    AS cargo,
       d.nome      AS departamento
  FROM funcionario f
  INNER JOIN cargo        c ON c.id_cargo        = f.id_cargo
  INNER JOIN departamento d ON d.id_departamento = f.id_departamento
 ORDER BY d.nome, f.nome;

-- J2: Departamentos e seus respectivos gerentes
SELECT d.sigla, d.nome AS departamento, g.nome AS gerente
  FROM departamento d
  LEFT JOIN funcionario g ON g.id_funcionario = d.id_gerente
 ORDER BY d.nome;

-- J3: Equipe de cada projeto, com a função e as horas semanais
SELECT p.nome            AS projeto,
       f.nome            AS funcionario,
       a.funcao_projeto,
       a.horas_semanais
  FROM alocacao a
  INNER JOIN projeto     p ON p.id_projeto     = a.id_projeto
  INNER JOIN funcionario f ON f.id_funcionario = a.id_funcionario
 ORDER BY p.nome, a.horas_semanais DESC;

-- J4: Dependentes e o funcionário responsável
SELECT f.nome AS funcionario,
       dp.nome AS dependente,
       dp.parentesco,
       TIMESTAMPDIFF(YEAR, dp.data_nascimento, CURDATE()) AS idade
  FROM dependente dp
  INNER JOIN funcionario f ON f.id_funcionario = dp.id_funcionario
 ORDER BY f.nome, dp.num_dependente;

-- J5: Estagiários com instituição de ensino, curso e departamento
SELECT f.nome, e.instituicao_ensino, e.curso, e.data_fim_contrato, d.sigla AS depto
  FROM estagiario e
  INNER JOIN funcionario  f ON f.id_funcionario  = e.id_funcionario
  INNER JOIN departamento d ON d.id_departamento = f.id_departamento
 ORDER BY e.data_fim_contrato;

-- =====================================================================
-- CONSULTAS COM GROUP BY (2)
-- =====================================================================

-- G1: Quantidade de funcionários por departamento
SELECT d.nome AS departamento, COUNT(f.id_funcionario) AS qtd_funcionarios
  FROM departamento d
  LEFT JOIN funcionario f ON f.id_departamento = d.id_departamento
 GROUP BY d.id_departamento, d.nome
 ORDER BY qtd_funcionarios DESC;

-- G2: Total de horas semanais e número de pessoas alocadas por projeto
SELECT p.nome AS projeto,
       COUNT(a.id_funcionario) AS pessoas_alocadas,
       SUM(a.horas_semanais)   AS total_horas_semanais
  FROM projeto p
  INNER JOIN alocacao a ON a.id_projeto = p.id_projeto
 GROUP BY p.id_projeto, p.nome
 ORDER BY total_horas_semanais DESC;

-- =====================================================================
-- CONSULTAS COM FUNÇÕES DE AGREGAÇÃO (2)
-- =====================================================================

-- A1: Média, maior e menor salário da empresa
SELECT ROUND(AVG(salario), 2) AS media_salarial,
       MAX(salario)           AS maior_salario,
       MIN(salario)           AS menor_salario
  FROM funcionario;

-- A2: Valor total da folha mensal e quantidade de funcionários ativos
SELECT COUNT(*)     AS funcionarios_ativos,
       SUM(salario) AS total_folha_mensal
  FROM funcionario
 WHERE status = 'ATIVO';

-- =====================================================================
-- CONSULTAS COM SUBCONSULTA (2)
-- =====================================================================

-- Q1: Funcionários que ganham acima da média salarial da empresa
SELECT nome, salario
  FROM funcionario
 WHERE salario > (SELECT AVG(salario) FROM funcionario)
 ORDER BY salario DESC;

-- Q2: Funcionários que não estão alocados em nenhum projeto
SELECT nome
  FROM funcionario
 WHERE id_funcionario NOT IN (SELECT id_funcionario FROM alocacao)
 ORDER BY nome;

-- =====================================================================
-- CONSULTA COM HAVING (1)
-- =====================================================================

-- H1: Departamentos com mais de 3 funcionários e sua média salarial
SELECT d.nome AS departamento,
       COUNT(f.id_funcionario)  AS qtd_funcionarios,
       ROUND(AVG(f.salario), 2) AS media_salarial
  FROM departamento d
  INNER JOIN funcionario f ON f.id_departamento = d.id_departamento
 GROUP BY d.id_departamento, d.nome
HAVING COUNT(f.id_funcionario) > 3
 ORDER BY qtd_funcionarios DESC;
