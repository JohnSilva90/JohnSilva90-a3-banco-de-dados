-- =====================================================================
-- PROJETO FINAL A3 - BANCO DE DADOS
-- Sistema de Gestão de Funcionários - NovaTech Soluções Ltda.
-- Arquivo 01: DDL (criação das estruturas)
-- SGBD: MySQL 8.0+ / MariaDB 10.5+
-- =====================================================================

DROP DATABASE IF EXISTS gestao_funcionarios;
CREATE DATABASE gestao_funcionarios
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestao_funcionarios;

-- ---------------------------------------------------------------------
-- DEPARTAMENTO
-- (a FK do gerente é adicionada depois, pois funcionario ainda não existe)
-- ---------------------------------------------------------------------
CREATE TABLE departamento (
  id_departamento INT          NOT NULL AUTO_INCREMENT,
  nome            VARCHAR(60)  NOT NULL,
  sigla           VARCHAR(10)  NOT NULL,
  id_gerente      INT          NULL,
  CONSTRAINT pk_departamento PRIMARY KEY (id_departamento),
  CONSTRAINT uq_departamento_nome  UNIQUE (nome),
  CONSTRAINT uq_departamento_sigla UNIQUE (sigla)
);

-- ---------------------------------------------------------------------
-- CARGO
-- ---------------------------------------------------------------------
CREATE TABLE cargo (
  id_cargo        INT           NOT NULL AUTO_INCREMENT,
  titulo          VARCHAR(60)   NOT NULL,
  nivel           ENUM('ESTAGIO','JUNIOR','PLENO','SENIOR','GESTAO') NOT NULL,
  salario_minimo  DECIMAL(10,2) NOT NULL,
  salario_maximo  DECIMAL(10,2) NOT NULL,
  CONSTRAINT pk_cargo PRIMARY KEY (id_cargo),
  CONSTRAINT uq_cargo_titulo UNIQUE (titulo),
  CONSTRAINT ck_cargo_faixa CHECK (salario_minimo > 0 AND salario_maximo >= salario_minimo)
);

-- ---------------------------------------------------------------------
-- FUNCIONARIO (entidade genérica / superclasse)
-- ---------------------------------------------------------------------
CREATE TABLE funcionario (
  id_funcionario  INT           NOT NULL AUTO_INCREMENT,
  nome            VARCHAR(100)  NOT NULL,
  cpf             CHAR(11)      NOT NULL,
  email           VARCHAR(100)  NOT NULL,
  data_nascimento DATE          NOT NULL,
  data_admissao   DATE          NOT NULL,
  salario         DECIMAL(10,2) NOT NULL,
  tipo            ENUM('EFETIVO','ESTAGIARIO') NOT NULL,
  status          ENUM('ATIVO','AFASTADO','DESLIGADO') NOT NULL DEFAULT 'ATIVO',
  id_departamento INT           NOT NULL,
  id_cargo        INT           NOT NULL,
  CONSTRAINT pk_funcionario PRIMARY KEY (id_funcionario),
  CONSTRAINT uq_funcionario_cpf   UNIQUE (cpf),
  CONSTRAINT uq_funcionario_email UNIQUE (email),
  CONSTRAINT ck_funcionario_salario CHECK (salario > 0),
  CONSTRAINT ck_funcionario_datas   CHECK (data_admissao > data_nascimento),
  CONSTRAINT fk_funcionario_departamento FOREIGN KEY (id_departamento)
    REFERENCES departamento (id_departamento)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_funcionario_cargo FOREIGN KEY (id_cargo)
    REFERENCES cargo (id_cargo)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Gerente do departamento também é um funcionário (relacionamento "gerencia")
ALTER TABLE departamento
  ADD CONSTRAINT fk_departamento_gerente FOREIGN KEY (id_gerente)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE SET NULL;

-- ---------------------------------------------------------------------
-- ESPECIALIZAÇÕES DE FUNCIONARIO (generalização/especialização)
-- ---------------------------------------------------------------------
CREATE TABLE efetivo (
  id_funcionario  INT          NOT NULL,
  pis             CHAR(11)     NOT NULL,
  numero_ctps     VARCHAR(15)  NOT NULL,
  vale_transporte BOOLEAN      NOT NULL DEFAULT FALSE,
  CONSTRAINT pk_efetivo PRIMARY KEY (id_funcionario),
  CONSTRAINT uq_efetivo_pis UNIQUE (pis),
  CONSTRAINT fk_efetivo_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE estagiario (
  id_funcionario         INT          NOT NULL,
  instituicao_ensino     VARCHAR(100) NOT NULL,
  curso                  VARCHAR(80)  NOT NULL,
  data_fim_contrato      DATE         NOT NULL,
  carga_horaria_semanal  TINYINT      NOT NULL,
  CONSTRAINT pk_estagiario PRIMARY KEY (id_funcionario),
  CONSTRAINT ck_estagiario_carga CHECK (carga_horaria_semanal BETWEEN 10 AND 30),
  CONSTRAINT fk_estagiario_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- TELEFONE (atributo multivalorado de funcionario -> tabela própria, 1FN)
-- ---------------------------------------------------------------------
CREATE TABLE telefone_funcionario (
  id_telefone     INT          NOT NULL AUTO_INCREMENT,
  id_funcionario  INT          NOT NULL,
  numero          VARCHAR(15)  NOT NULL,
  tipo            ENUM('CELULAR','RESIDENCIAL','RECADO') NOT NULL DEFAULT 'CELULAR',
  CONSTRAINT pk_telefone PRIMARY KEY (id_telefone),
  CONSTRAINT uq_telefone UNIQUE (id_funcionario, numero),
  CONSTRAINT fk_telefone_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- DEPENDENTE (entidade fraca: depende de funcionario)
-- ---------------------------------------------------------------------
CREATE TABLE dependente (
  id_funcionario   INT          NOT NULL,
  num_dependente   TINYINT      NOT NULL,
  nome             VARCHAR(100) NOT NULL,
  parentesco       ENUM('FILHO(A)','CONJUGE','PAI','MAE','OUTRO') NOT NULL,
  data_nascimento  DATE         NOT NULL,
  CONSTRAINT pk_dependente PRIMARY KEY (id_funcionario, num_dependente),
  CONSTRAINT fk_dependente_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- PROJETO
-- ---------------------------------------------------------------------
CREATE TABLE projeto (
  id_projeto       INT           NOT NULL AUTO_INCREMENT,
  nome             VARCHAR(80)   NOT NULL,
  descricao        VARCHAR(255)  NULL,
  data_inicio      DATE          NOT NULL,
  data_fim         DATE          NULL,
  orcamento        DECIMAL(12,2) NOT NULL,
  id_departamento  INT           NOT NULL,
  CONSTRAINT pk_projeto PRIMARY KEY (id_projeto),
  CONSTRAINT uq_projeto_nome UNIQUE (nome),
  CONSTRAINT ck_projeto_datas CHECK (data_fim IS NULL OR data_fim >= data_inicio),
  CONSTRAINT ck_projeto_orcamento CHECK (orcamento >= 0),
  CONSTRAINT fk_projeto_departamento FOREIGN KEY (id_departamento)
    REFERENCES departamento (id_departamento)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ---------------------------------------------------------------------
-- ALOCACAO (tabela associativa: relacionamento N:N funcionario x projeto)
-- ---------------------------------------------------------------------
CREATE TABLE alocacao (
  id_funcionario   INT          NOT NULL,
  id_projeto       INT          NOT NULL,
  funcao_projeto   VARCHAR(50)  NOT NULL,
  horas_semanais   TINYINT      NOT NULL,
  data_entrada     DATE         NOT NULL,
  CONSTRAINT pk_alocacao PRIMARY KEY (id_funcionario, id_projeto),
  CONSTRAINT ck_alocacao_horas CHECK (horas_semanais BETWEEN 1 AND 44),
  CONSTRAINT fk_alocacao_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_alocacao_projeto FOREIGN KEY (id_projeto)
    REFERENCES projeto (id_projeto)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- REGISTRO DE PONTO
-- ---------------------------------------------------------------------
CREATE TABLE registro_ponto (
  id_registro      INT      NOT NULL AUTO_INCREMENT,
  id_funcionario   INT      NOT NULL,
  data_registro    DATE     NOT NULL,
  hora_entrada     TIME     NOT NULL,
  hora_saida       TIME     NULL,
  CONSTRAINT pk_registro_ponto PRIMARY KEY (id_registro),
  CONSTRAINT uq_ponto_dia UNIQUE (id_funcionario, data_registro),
  CONSTRAINT ck_ponto_horario CHECK (hora_saida IS NULL OR hora_saida > hora_entrada),
  CONSTRAINT fk_ponto_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- FERIAS
-- ---------------------------------------------------------------------
CREATE TABLE ferias (
  id_ferias        INT      NOT NULL AUTO_INCREMENT,
  id_funcionario   INT      NOT NULL,
  data_inicio      DATE     NOT NULL,
  data_fim         DATE     NOT NULL,
  status           ENUM('SOLICITADA','APROVADA','CONCLUIDA','CANCELADA') NOT NULL DEFAULT 'SOLICITADA',
  CONSTRAINT pk_ferias PRIMARY KEY (id_ferias),
  CONSTRAINT ck_ferias_periodo CHECK (data_fim >= data_inicio AND DATEDIFF(data_fim, data_inicio) < 30),
  CONSTRAINT fk_ferias_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- HISTORICO SALARIAL
-- ---------------------------------------------------------------------
CREATE TABLE historico_salarial (
  id_historico      INT           NOT NULL AUTO_INCREMENT,
  id_funcionario    INT           NOT NULL,
  salario_anterior  DECIMAL(10,2) NOT NULL,
  salario_novo      DECIMAL(10,2) NOT NULL,
  data_alteracao    DATE          NOT NULL,
  motivo            VARCHAR(100)  NOT NULL,
  CONSTRAINT pk_historico PRIMARY KEY (id_historico),
  CONSTRAINT fk_historico_funcionario FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- =====================================================================
-- GATILHOS (TRIGGERS) - regras de negócio
-- RN03: salário deve estar dentro da faixa salarial do cargo
-- RN05: férias somente após 12 meses de admissão
-- RN09: toda alteração de salário é registrada no histórico
-- =====================================================================
DELIMITER //

CREATE TRIGGER trg_funcionario_valida_salario_ins
BEFORE INSERT ON funcionario
FOR EACH ROW
BEGIN
  DECLARE v_min DECIMAL(10,2);
  DECLARE v_max DECIMAL(10,2);
  SELECT salario_minimo, salario_maximo INTO v_min, v_max
    FROM cargo WHERE id_cargo = NEW.id_cargo;
  IF NEW.salario < v_min OR NEW.salario > v_max THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'RN03: salario fora da faixa salarial do cargo';
  END IF;
END//

CREATE TRIGGER trg_funcionario_valida_salario_upd
BEFORE UPDATE ON funcionario
FOR EACH ROW
BEGIN
  DECLARE v_min DECIMAL(10,2);
  DECLARE v_max DECIMAL(10,2);
  SELECT salario_minimo, salario_maximo INTO v_min, v_max
    FROM cargo WHERE id_cargo = NEW.id_cargo;
  IF NEW.salario < v_min OR NEW.salario > v_max THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'RN03: salario fora da faixa salarial do cargo';
  END IF;
END//

CREATE TRIGGER trg_funcionario_historico_salario
AFTER UPDATE ON funcionario
FOR EACH ROW
BEGIN
  IF NEW.salario <> OLD.salario THEN
    INSERT INTO historico_salarial
      (id_funcionario, salario_anterior, salario_novo, data_alteracao, motivo)
    VALUES
      (NEW.id_funcionario, OLD.salario, NEW.salario, CURDATE(), 'Alteracao registrada automaticamente');
  END IF;
END//

CREATE TRIGGER trg_ferias_valida_admissao
BEFORE INSERT ON ferias
FOR EACH ROW
BEGIN
  DECLARE v_admissao DATE;
  SELECT data_admissao INTO v_admissao
    FROM funcionario WHERE id_funcionario = NEW.id_funcionario;
  IF NEW.data_inicio < DATE_ADD(v_admissao, INTERVAL 12 MONTH) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'RN05: ferias somente apos 12 meses de admissao';
  END IF;
END//

DELIMITER ;
