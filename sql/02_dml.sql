-- =====================================================================
-- PROJETO FINAL A3 - BANCO DE DADOS
-- Sistema de Gestão de Funcionários - NovaTech Soluções Ltda.
-- Arquivo 02: DML (INSERT, UPDATE, DELETE) com dados fictícios
-- =====================================================================

USE gestao_funcionarios;

-- ---------------------------------------------------------------------
-- INSERT: departamentos (gerente definido depois dos funcionários)
-- ---------------------------------------------------------------------
INSERT INTO departamento (id_departamento, nome, sigla) VALUES
  (1, 'Tecnologia da Informação', 'TI'),
  (2, 'Recursos Humanos',         'RH'),
  (3, 'Financeiro',               'FIN'),
  (4, 'Comercial',                'COM'),
  (5, 'Operações e Suporte',      'OPS');

-- ---------------------------------------------------------------------
-- INSERT: cargos
-- ---------------------------------------------------------------------
INSERT INTO cargo (id_cargo, titulo, nivel, salario_minimo, salario_maximo) VALUES
  (1, 'Gerente de Departamento',   'GESTAO',  8000.00, 15000.00),
  (2, 'Desenvolvedor Sênior',      'SENIOR',  7000.00, 12000.00),
  (3, 'Analista de Sistemas',      'PLENO',   4500.00,  7500.00),
  (4, 'Desenvolvedor Júnior',      'JUNIOR',  3000.00,  4500.00),
  (5, 'Analista de RH',            'PLENO',   3500.00,  5500.00),
  (6, 'Analista Financeiro',       'PLENO',   3800.00,  6000.00),
  (7, 'Vendedor',                  'JUNIOR',  2000.00,  4000.00),
  (8, 'Técnico de Suporte',        'JUNIOR',  2200.00,  3500.00),
  (9, 'Estagiário',                'ESTAGIO', 1000.00,  1600.00);

-- ---------------------------------------------------------------------
-- INSERT: funcionários (1 a 9 = integrantes da equipe)
-- ---------------------------------------------------------------------
INSERT INTO funcionario
  (id_funcionario, nome, cpf, email, data_nascimento, data_admissao, salario, tipo, status, id_departamento, id_cargo)
VALUES
  ( 1, 'John Herbet Silva Trindade', '10000000001', 'john.trindade@novatech.com.br',             '1995-04-18', '2019-03-11', 9500.00, 'EFETIVO',    'ATIVO',    1, 1),
  ( 2, 'Adalto Alves Moreira Júnior', '10000000002', 'adalto.junior@novatech.com.br',           '1990-09-02', '2020-05-04', 8200.00, 'EFETIVO',    'ATIVO',    1, 2),
  ( 3, 'Marcos Tulyo Rodrigues Xavier', '10000000003', 'marcos.xavier@novatech.com.br',            '1997-01-25', '2021-08-02', 5800.00, 'EFETIVO',    'ATIVO',    1, 3),
  ( 4, 'Samuel Marinho Bezerra', '10000000004', 'samuel.bezerra@novatech.com.br',           '2000-06-30', '2023-02-13', 3600.00, 'EFETIVO',    'ATIVO',    1, 4),
  ( 5, 'Blairo Eduardo Veiga Penido', '10000000005', 'blairo.penido@novatech.com.br',           '1988-11-14', '2018-10-01', 9000.00, 'EFETIVO',    'ATIVO',    3, 1),
  ( 6, 'Ériston Vitor Fernandes Brito', '10000000006', 'eriston.brito@novatech.com.br',         '1992-03-08', '2020-01-20', 8500.00, 'EFETIVO',    'ATIVO',    2, 1),
  ( 7, 'Ítalo Ruan Santos Oliveira', '10000000007', 'italo.oliveira@novatech.com.br',            '1994-07-21', '2021-04-05', 8800.00, 'EFETIVO',    'ATIVO',    4, 1),
  ( 8, 'Guilherme Antonio Andrade Fernandes', '10000000008', 'guilherme.fernandes@novatech.com.br',        '1998-12-03', '2022-06-06', 4700.00, 'EFETIVO',    'ATIVO',    3, 6),
  ( 9, 'Leonardo Gonçalves Nunes', '10000000009', 'leonardo.nunes@novatech.com.br',         '2004-02-17', '2025-08-04', 1400.00, 'ESTAGIARIO', 'ATIVO',    1, 9),
  (10, 'Mariana Costa Lima',     '10000000010', 'mariana.lima@novatech.com.br',     '1986-05-27', '2017-06-12', 8700.00, 'EFETIVO',    'ATIVO',    5, 1),
  (11, 'Fernanda Alves Rocha',   '10000000011', 'fernanda.rocha@novatech.com.br',   '1996-10-10', '2022-03-07', 4200.00, 'EFETIVO',    'ATIVO',    2, 5),
  (12, 'Carlos Eduardo Nunes',   '10000000012', 'carlos.nunes@novatech.com.br',     '1999-08-15', '2022-09-19', 2800.00, 'EFETIVO',    'ATIVO',    4, 7),
  (13, 'Patrícia Souza Melo',    '10000000013', 'patricia.melo@novatech.com.br',    '1993-02-28', '2021-11-08', 3100.00, 'EFETIVO',    'ATIVO',    4, 7),
  (14, 'Rafael Teixeira Dias',   '10000000014', 'rafael.dias@novatech.com.br',      '2001-04-04', '2024-01-15', 2600.00, 'EFETIVO',    'ATIVO',    5, 8),
  (15, 'Juliana Ribeiro Santos', '10000000015', 'juliana.santos@novatech.com.br',   '2005-07-19', '2025-09-01', 1200.00, 'ESTAGIARIO', 'ATIVO',    3, 9),
  (16, 'Bruno Henrique Pires',   '10000000016', 'bruno.pires@novatech.com.br',      '1991-12-22', '2020-07-27', 3000.00, 'EFETIVO',    'ATIVO',    5, 8),
  (17, 'Camila Ferreira Gomes',  '10000000017', 'camila.gomes@novatech.com.br',     '2006-01-09', '2026-02-02', 1100.00, 'ESTAGIARIO', 'ATIVO',    4, 9),
  (18, 'Lucas Martins Prado',    '10000000018', 'lucas.prado@novatech.com.br',      '1997-09-13', '2025-03-10', 2400.00, 'EFETIVO',    'AFASTADO', 4, 7);

-- Define o gerente de cada departamento
UPDATE departamento SET id_gerente = 1  WHERE id_departamento = 1;
UPDATE departamento SET id_gerente = 6  WHERE id_departamento = 2;
UPDATE departamento SET id_gerente = 5  WHERE id_departamento = 3;
UPDATE departamento SET id_gerente = 7  WHERE id_departamento = 4;
UPDATE departamento SET id_gerente = 10 WHERE id_departamento = 5;

-- ---------------------------------------------------------------------
-- INSERT: especializações (efetivo / estagiário)
-- ---------------------------------------------------------------------
INSERT INTO efetivo (id_funcionario, pis, numero_ctps, vale_transporte) VALUES
  ( 1, '20000000001', '1234567-0001', FALSE),
  ( 2, '20000000002', '1234567-0002', FALSE),
  ( 3, '20000000003', '1234567-0003', TRUE),
  ( 4, '20000000004', '1234567-0004', TRUE),
  ( 5, '20000000005', '1234567-0005', FALSE),
  ( 6, '20000000006', '1234567-0006', FALSE),
  ( 7, '20000000007', '1234567-0007', FALSE),
  ( 8, '20000000008', '1234567-0008', TRUE),
  (10, '20000000010', '1234567-0010', FALSE),
  (11, '20000000011', '1234567-0011', TRUE),
  (12, '20000000012', '1234567-0012', TRUE),
  (13, '20000000013', '1234567-0013', TRUE),
  (14, '20000000014', '1234567-0014', TRUE),
  (16, '20000000016', '1234567-0016', TRUE),
  (18, '20000000018', '1234567-0018', TRUE);

INSERT INTO estagiario (id_funcionario, instituicao_ensino, curso, data_fim_contrato, carga_horaria_semanal) VALUES
  ( 9, 'UNIFG',  'Análise e Desenvolvimento de Sistemas', '2027-08-03', 30),
  (15, 'UNIFG',  'Ciências Contábeis',                    '2026-12-31', 30),
  (17, 'UNEB',   'Administração',                         '2027-02-01', 20);

-- ---------------------------------------------------------------------
-- INSERT: telefones
-- ---------------------------------------------------------------------
INSERT INTO telefone_funcionario (id_funcionario, numero, tipo) VALUES
  ( 1, '77999010001', 'CELULAR'),
  ( 1, '7734510001',  'RESIDENCIAL'),
  ( 2, '77999010002', 'CELULAR'),
  ( 3, '77999010003', 'CELULAR'),
  ( 4, '77999010004', 'CELULAR'),
  ( 5, '77999010005', 'CELULAR'),
  ( 5, '7734510005',  'RESIDENCIAL'),
  ( 6, '77999010006', 'CELULAR'),
  ( 7, '77999010007', 'CELULAR'),
  ( 8, '77999010008', 'CELULAR'),
  ( 9, '77999010009', 'CELULAR'),
  ( 9, '77999020009', 'RECADO'),
  (10, '77999010010', 'CELULAR'),
  (11, '77999010011', 'CELULAR'),
  (12, '77999010012', 'CELULAR'),
  (13, '77999010013', 'CELULAR'),
  (14, '77999010014', 'CELULAR'),
  (15, '77999010015', 'CELULAR'),
  (16, '77999010016', 'CELULAR'),
  (17, '77999010017', 'CELULAR'),
  (18, '77999010018', 'CELULAR');

-- ---------------------------------------------------------------------
-- INSERT: dependentes (entidade fraca)
-- ---------------------------------------------------------------------
INSERT INTO dependente (id_funcionario, num_dependente, nome, parentesco, data_nascimento) VALUES
  ( 1, 1, 'Ana Clara',        'FILHO(A)', '2017-06-10'),
  (12, 1, 'Beatriz Moura',    'CONJUGE',  '1999-08-22'),
  ( 2, 1, 'Pedro Henrique',   'FILHO(A)', '2015-03-14'),
  ( 2, 2, 'Lara Vitória',     'FILHO(A)', '2018-11-30'),
  ( 5, 1, 'Sofia Almeida',    'CONJUGE',  '1989-01-05'),
  ( 7, 1, 'Miguel Arcanjo',   'FILHO(A)', '2020-09-09'),
  (10, 1, 'Heitor Costa',     'FILHO(A)', '2012-04-16'),
  (13, 1, 'Maria Eduarda',    'FILHO(A)', '2019-07-01'),
  (16, 1, 'Joana Pires',      'MAE',      '1965-02-11');

-- ---------------------------------------------------------------------
-- INSERT: projetos
-- ---------------------------------------------------------------------
INSERT INTO projeto (id_projeto, nome, descricao, data_inicio, data_fim, orcamento, id_departamento) VALUES
  (1, 'Portal do Colaborador',
      'Sistema web para o funcionário consultar holerite, ponto e férias',
      '2026-01-12', NULL,         120000.00, 1),
  (2, 'Migração para Nuvem',
      'Migração dos servidores locais para a nuvem',
      '2025-06-02', '2026-03-31',  85000.00, 1),
  (3, 'Programa de Integração',
      'Treinamento e acolhimento de novos funcionários',
      '2026-04-01', NULL,          15000.00, 2),
  (4, 'Expansão Comercial Sudoeste Baiano',
      'Abertura de novos clientes na região de Guanambi',
      '2026-02-16', NULL,          60000.00, 4),
  (5, 'Automação de Relatórios Financeiros',
      'Geração automática dos relatórios mensais',
      '2026-05-04', NULL,          30000.00, 3);

-- ---------------------------------------------------------------------
-- INSERT: alocações (N:N funcionário x projeto)
-- ---------------------------------------------------------------------
INSERT INTO alocacao (id_funcionario, id_projeto, funcao_projeto, horas_semanais, data_entrada) VALUES
  ( 1, 1, 'Gerente do Projeto',    10, '2026-01-12'),
  ( 2, 1, 'Líder Técnico',         30, '2026-01-12'),
  ( 3, 1, 'Analista de Requisitos', 20, '2026-01-19'),
  ( 4, 1, 'Desenvolvedor',         35, '2026-02-02'),
  ( 9, 1, 'Desenvolvedor (estágio)', 20, '2026-02-02'),
  ( 2, 2, 'Arquiteto de Nuvem',     10, '2025-06-02'),
  ( 3, 2, 'Analista de Infraestrutura', 15, '2025-06-02'),
  ( 6, 3, 'Coordenador',            8, '2026-04-01'),
  (11, 3, 'Instrutora',            20, '2026-04-01'),
  ( 7, 4, 'Coordenador Comercial', 12, '2026-02-16'),
  (12, 4, 'Vendedor de Campo',     30, '2026-02-16'),
  (13, 4, 'Vendedora de Campo',    30, '2026-03-02'),
  ( 5, 5, 'Patrocinador',           4, '2026-05-04'),
  ( 8, 5, 'Analista de Dados',     25, '2026-05-04'),
  ( 3, 5, 'Desenvolvedor de Integração', 10, '2026-05-11');

-- ---------------------------------------------------------------------
-- INSERT: registros de ponto (amostra de novembro/2026)
-- ---------------------------------------------------------------------
INSERT INTO registro_ponto (id_funcionario, data_registro, hora_entrada, hora_saida) VALUES
  ( 1, '2026-11-16', '08:00:00', '17:05:00'),
  ( 1, '2026-11-17', '07:55:00', '17:00:00'),
  ( 2, '2026-11-16', '08:10:00', '17:20:00'),
  ( 3, '2026-11-16', '08:02:00', '17:01:00'),
  ( 4, '2026-11-16', '09:00:00', '18:00:00'),
  ( 4, '2026-11-17', '08:58:00', '18:03:00'),
  ( 9, '2026-11-16', '13:00:00', '19:00:00'),
  (11, '2026-11-16', '08:00:00', '17:00:00'),
  (12, '2026-11-16', '07:30:00', '16:30:00'),
  (14, '2026-11-16', '07:00:00', '16:00:00'),
  (14, '2026-11-17', '07:00:00', NULL);

-- ---------------------------------------------------------------------
-- INSERT: férias
-- ---------------------------------------------------------------------
INSERT INTO ferias (id_funcionario, data_inicio, data_fim, status) VALUES
  ( 1, '2026-01-05', '2026-01-24', 'CONCLUIDA'),
  ( 2, '2026-07-06', '2026-07-25', 'CONCLUIDA'),
  ( 5, '2026-12-14', '2027-01-02', 'APROVADA'),
  (13, '2026-12-21', '2027-01-09', 'SOLICITADA'),
  (16, '2026-10-05', '2026-10-24', 'CONCLUIDA');

-- ---------------------------------------------------------------------
-- INSERT: histórico salarial (reajustes anteriores)
-- ---------------------------------------------------------------------
INSERT INTO historico_salarial (id_funcionario, salario_anterior, salario_novo, data_alteracao, motivo) VALUES
  (1, 7800.00, 9500.00, '2023-03-01', 'Promoção a Gerente de TI'),
  (3, 5000.00, 5800.00, '2024-08-01', 'Mérito'),
  (8, 4200.00, 4700.00, '2025-06-01', 'Dissídio coletivo');

-- =====================================================================
-- UPDATE (manipulação de dados)
-- =====================================================================

-- U1: reajuste de 10% para Samuel Marinho Bezerra (o gatilho grava no histórico salarial)
UPDATE funcionario
   SET salario = salario * 1.10
 WHERE id_funcionario = 4;

-- U2: Lucas Martins Prado retorna do afastamento
UPDATE funcionario
   SET status = 'ATIVO'
 WHERE id_funcionario = 18;

-- U3: as férias aprovadas de Blairo Eduardo Veiga Penido têm a data ajustada
UPDATE ferias
   SET data_inicio = '2026-12-21', data_fim = '2027-01-09'
 WHERE id_funcionario = 5 AND status = 'APROVADA';

-- U4: registra a saída de Rafael no ponto que ficou em aberto
UPDATE registro_ponto
   SET hora_saida = '16:02:00'
 WHERE id_funcionario = 14 AND data_registro = '2026-11-17';

-- =====================================================================
-- DELETE (manipulação de dados)
-- =====================================================================

-- D1: remove a dependente cônjuge do funcionário Blairo Eduardo Veiga Penido (cadastro feito por engano)
DELETE FROM dependente
 WHERE id_funcionario = 5 AND num_dependente = 1;

-- D2: remove um registro de ponto lançado por engano
DELETE FROM registro_ponto
 WHERE id_funcionario = 4 AND data_registro = '2026-11-17';

-- D3: cancela (remove) a solicitação de férias de Patrícia
DELETE FROM ferias
 WHERE id_funcionario = 13 AND status = 'SOLICITADA';
