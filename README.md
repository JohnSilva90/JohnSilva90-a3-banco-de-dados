# Sistema de Gestão de Funcionários — Banco de Dados

Projeto Final A3 da disciplina **Banco de Dados** do curso de Análise e Desenvolvimento de Sistemas do **Centro Universitário FG (UniFG)**, Guanambi/BA, 2026.
Professor: Joilson Moreira.

Banco de dados relacional da **NovaTech Soluções Ltda.**, uma empresa fictícia que controlava seus funcionários em planilhas. O projeto passa por todas as etapas: levantamento de requisitos, modelo conceitual, modelo lógico, normalização (1FN, 2FN e 3FN), implementação física, manipulação dos dados e consultas SQL.

## Equipe

- Adalto Alves Moreira Júnior
- Blairo Eduardo Veiga Penido
- Ériston Vitor Fernandes Brito
- Guilherme Antonio Andrade Fernandes
- Ítalo Ruan Santos Oliveira
- John Herbet Silva Trindade
- Leonardo Gonçalves Nunes
- Marcos Tulyo Rodrigues Xavier
- Samuel Marinho Bezerra

## Estrutura do repositório

```
sql/
  gestao_funcionarios_completo.sql   -> script único: cria o banco, insere os dados e roda as consultas
  01_ddl.sql                         -> criação das tabelas, restrições e gatilhos (DDL)
  02_dml.sql                         -> INSERT, UPDATE e DELETE com dados fictícios (DML)
  03_consultas.sql                   -> as 17 consultas SQL
diagramas/
  modelo_conceitual.png              -> Diagrama Entidade-Relacionamento (notação de Peter Chen)
  modelo_logico.png                  -> modelo lógico com as 12 tabelas
```

## Como executar

O script funciona no **MySQL 8** e no **MariaDB** (que vem no XAMPP).

### Opção 1: XAMPP + phpMyAdmin

1. Abra o **XAMPP Control Panel** e clique em **Start** no **Apache** e no **MySQL**.
2. No navegador, acesse `http://localhost/phpmyadmin`.
3. **Sem selecionar nenhum banco**, vá na aba **Importar**, escolha `sql/gestao_funcionarios_completo.sql` e clique em **Importar**.
4. O banco `gestao_funcionarios` aparece na lateral. Para rodar uma consulta, clique no banco, abra a aba **SQL**, cole a consulta e clique em **Executar**.

### Opção 2: MySQL Workbench

1. Conecte na instância local.
2. Menu **File → Open SQL Script** e escolha `sql/gestao_funcionarios_completo.sql`.
3. Clique no ícone de raio (⚡) para executar o script inteiro.

> O script começa com `DROP DATABASE IF EXISTS gestao_funcionarios`, então pode ser executado quantas vezes for preciso: ele sempre recria o banco do zero.

## O banco em números

| Item | Quantidade |
|---|---|
| Tabelas | 12 |
| Chaves estrangeiras | 13 |
| Gatilhos (triggers) | 4 |
| Regras de negócio | 12 (RN01 a RN12) |
| Registros fictícios inseridos | 119 |
| Consultas SQL | 17 (5 simples, 5 JOIN, 2 GROUP BY, 2 agregação, 2 subconsultas, 1 HAVING) |

## Modelo conceitual

![Modelo conceitual](diagramas/modelo_conceitual.png)

## Modelo lógico

![Modelo lógico](diagramas/modelo_logico.png)

## Roteiro da demonstração

1. Importar `gestao_funcionarios_completo.sql`.
2. Mostrar algumas consultas, por exemplo a **J1** (funcionário com cargo e departamento), a **Q1** (quem ganha acima da média) e a **H1** (departamentos com mais de 3 funcionários).
3. Mostrar uma regra de negócio funcionando. O comando abaixo deve ser **bloqueado** com a mensagem `RN03: salario fora da faixa salarial do cargo`:

```sql
UPDATE funcionario SET salario = 20000 WHERE id_funcionario = 4;
```

4. Mostrar o histórico salarial gravado automaticamente pelo gatilho:

```sql
SELECT * FROM historico_salarial;
```

---

Todos os dados (CPF, PIS, telefones, e-mails, salários e datas) são fictícios e foram criados apenas para fins acadêmicos.
