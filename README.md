# Sistema de Gestão de Funcionários — Banco de Dados

Projeto Final A3 da disciplina **Banco de Dados** do curso de Análise e Desenvolvimento de Sistemas do **Centro Universitário FG (UniFG)**, Guanambi/BA, 2026.
Professor: Joilson Moreira.

Banco de dados relacional da **NovaTech Soluções Ltda.**, uma empresa fictícia que controlava seus funcionários em planilhas. O projeto passa por todas as etapas: levantamento de requisitos, modelo conceitual, modelo lógico, normalização (1FN, 2FN e 3FN), implementação física, manipulação dos dados e consultas SQL.

## ✅ Checklist do dia da apresentação (siga na ordem)

| # | O que fazer | Como |
|---|---|---|
| 1 | Baixar os arquivos | Botão verde **Code → Download ZIP** nesta página → **Extrair tudo** |
| 2 | Abrir o XAMPP | Menu Iniciar → **XAMPP Control Panel** |
| 3 | Ligar o servidor | **Start** no **Apache** e **Start** no **MySQL** (os dois ficam verdes) |
| 4 | Abrir o phpMyAdmin | No navegador: **`localhost/phpmyadmin`** |
| 5 | Importar o banco | **Sem clicar em nenhum banco**, aba **Importar** → **Escolher arquivo** → `sql/gestao_funcionarios_completo.sql` → **Importar** |
| 6 | Conferir | Na esquerda aparece **`gestao_funcionarios`** com **12 tabelas** |
| 7 | Rodar as consultas | Clique no banco → aba **SQL** → cole o comando → **Executar** |
| 8 | Mostrar as regras | Rode os comandos que **dão erro de propósito** (RN03 e RN05) |
| 9 | Recomeçar, se precisar | Importe o `gestao_funcionarios_completo.sql` de novo |

📘 **Detalhes de cada passo e solução de problemas:** [COMO_ABRIR.md](COMO_ABRIR.md)
🧾 **Comandos SQL explicados, prontos para copiar:** [COMANDOS_SQL.md](COMANDOS_SQL.md)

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
COMO_ABRIR.md                        -> passo a passo para abrir e apresentar
COMANDOS_SQL.md                      -> guia de comandos SQL com exemplos e erros comuns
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

> 📘 **Passo a passo completo, com XAMPP, MySQL Workbench, roteiro da apresentação e solução de problemas: [COMO_ABRIR.md](COMO_ABRIR.md)**

Resumo rápido com o XAMPP:

1. Baixe este repositório: botão verde **Code → Download ZIP** e extraia.
2. Abra o **XAMPP Control Panel** e clique em **Start** no **Apache** e no **MySQL**.
3. Acesse `http://localhost/phpmyadmin`.
4. **Sem selecionar nenhum banco**, clique na aba **Importar**, escolha `sql/gestao_funcionarios_completo.sql` e clique em **Importar**.
5. Clique no banco `gestao_funcionarios`, abra a aba **SQL**, cole uma consulta e clique em **Executar**.

O script funciona no **MySQL 8** e no **MariaDB** (que vem no XAMPP).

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

As consultas prontas para copiar e colar estão em [COMO_ABRIR.md](COMO_ABRIR.md#roteiro-da-demonstração).

---

Todos os dados (CPF, PIS, telefones, e-mails, salários e datas) são fictícios e foram criados apenas para fins acadêmicos.
