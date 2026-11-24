# Guia rápido de comandos SQL

Cola para a apresentação: o que cada comando faz, exemplos prontos com as tabelas deste banco e os erros mais comuns.

> Onde digitar: no phpMyAdmin, clique no banco **`gestao_funcionarios`** → aba **SQL** → cole o comando → **Executar**.

---

## 1. As tabelas e suas colunas

Os nomes abaixo são os que vão **depois do `SELECT`** e **dentro do `WHERE`**. Eles precisam ser escritos exatamente assim.

| Tabela | Colunas principais |
|---|---|
| `funcionario` | `id_funcionario`, `nome`, `cpf`, `email`, `data_nascimento`, `data_admissao`, `salario`, `tipo`, `status`, `id_departamento`, `id_cargo` |
| `departamento` | `id_departamento`, `nome`, `sigla`, `id_gerente` |
| `cargo` | `id_cargo`, `titulo`, `nivel`, `salario_minimo`, `salario_maximo` |
| `efetivo` | `id_funcionario`, `pis`, `numero_ctps`, `vale_transporte` |
| `estagiario` | `id_funcionario`, `instituicao_ensino`, `curso`, `data_fim_contrato`, `carga_horaria_semanal` |
| `telefone_funcionario` | `id_telefone`, `id_funcionario`, `numero`, `tipo` |
| `dependente` | `id_funcionario`, `num_dependente`, `nome`, `parentesco`, `data_nascimento` |
| `projeto` | `id_projeto`, `nome`, `descricao`, `data_inicio`, `data_fim`, `orcamento`, `id_departamento` |
| `alocacao` | `id_funcionario`, `id_projeto`, `funcao_projeto`, `horas_semanais`, `data_entrada` |
| `registro_ponto` | `id_registro`, `id_funcionario`, `data_registro`, `hora_entrada`, `hora_saida` |
| `ferias` | `id_ferias`, `id_funcionario`, `data_inicio`, `data_fim`, `status` |
| `historico_salarial` | `id_historico`, `id_funcionario`, `salario_anterior`, `salario_novo`, `data_alteracao`, `motivo` |

---

## 2. A estrutura de uma consulta

```text
SELECT  colunas que quero ver
  FROM  tabela de onde vêm os dados
 WHERE  filtro das linhas
 ORDER BY  coluna para ordenar;
```

| Comando | O que faz | Obrigatório? |
|---|---|---|
| `SELECT` | Escolhe **quais colunas** aparecem. `*` mostra todas. | Sim |
| `FROM` | Diz **de qual tabela** vêm os dados. | Sim |
| `WHERE` | **Filtra as linhas** (ex.: só quem ganha mais de 5 mil). | Não |
| `ORDER BY` | **Ordena** o resultado. `ASC` = crescente, `DESC` = decrescente. | Não |
| `;` | Marca o fim do comando. | Recomendado |

> ⚠️ **Depois do `SELECT` vêm sempre nomes de colunas**, nunca valores. `SELECT John` dá erro, porque não existe coluna "John". Para achar o John, use o `WHERE`.

---

## 3. Exemplos básicos

**Ver tudo de uma tabela**
```sql
SELECT * FROM funcionario;
```

**Escolher colunas**
```sql
SELECT nome, salario FROM funcionario;
```

**Ordenar do maior salário para o menor**
```sql
SELECT nome, salario FROM funcionario ORDER BY salario DESC;
```

**Ordenar por nome (A a Z)**
```sql
SELECT nome FROM funcionario ORDER BY nome ASC;
```

---

## 4. Filtros com WHERE

| Operador | Significado | Exemplo |
|---|---|---|
| `=` | igual | `WHERE status = 'ATIVO'` |
| `<>` | diferente | `WHERE tipo <> 'ESTAGIARIO'` |
| `>` `<` `>=` `<=` | maior, menor... | `WHERE salario > 5000` |
| `BETWEEN ... AND ...` | entre dois valores | `WHERE salario BETWEEN 3000 AND 6000` |
| `LIKE` | parecido com (texto) | `WHERE nome LIKE 'John%'` |
| `IS NULL` | campo vazio | `WHERE data_fim IS NULL` |
| `AND` / `OR` | combinar filtros | `WHERE salario > 3000 AND status = 'ATIVO'` |

> Textos e datas vão **entre aspas simples**: `'ATIVO'`, `'2022-01-01'`. Números vão **sem aspas**: `5000`.

**Buscar uma pessoa pelo nome**
```sql
SELECT nome, salario FROM funcionario WHERE nome LIKE 'John%';
```
`'John%'` = começa com John. `'%Silva%'` = tem Silva em qualquer parte.

**Só quem ganha mais de R$ 5.000**
```sql
SELECT nome, salario FROM funcionario WHERE salario > 5000;
```

**Admitidos a partir de 2022**
```sql
SELECT nome, data_admissao FROM funcionario WHERE data_admissao >= '2022-01-01';
```

**Projetos ainda em andamento**
```sql
SELECT nome FROM projeto WHERE data_fim IS NULL;
```

---

## 5. Juntando tabelas com JOIN

O `JOIN` liga duas tabelas pela chave estrangeira. As letras `f`, `c` e `d` são apelidos para não precisar escrever o nome inteiro da tabela.

**Funcionário com o nome do cargo**
```sql
SELECT f.nome, c.titulo
  FROM funcionario f
  INNER JOIN cargo c ON c.id_cargo = f.id_cargo;
```

**Funcionário com cargo e departamento**
```sql
SELECT f.nome, c.titulo AS cargo, d.nome AS departamento
  FROM funcionario f
  INNER JOIN cargo c ON c.id_cargo = f.id_cargo
  INNER JOIN departamento d ON d.id_departamento = f.id_departamento
 ORDER BY d.nome;
```

**Quem gerencia cada departamento**
```sql
SELECT d.nome AS departamento, g.nome AS gerente
  FROM departamento d
  LEFT JOIN funcionario g ON g.id_funcionario = d.id_gerente;
```

| Tipo | Diferença |
|---|---|
| `INNER JOIN` | Mostra só o que tem correspondência nas duas tabelas. |
| `LEFT JOIN` | Mostra tudo da tabela da esquerda, mesmo sem correspondência. |
| `AS` | Dá um nome (apelido) para a coluna no resultado. |

---

## 6. Contas e agrupamentos

| Função | O que calcula |
|---|---|
| `COUNT(...)` | Quantidade |
| `SUM(...)` | Soma |
| `AVG(...)` | Média |
| `MAX(...)` / `MIN(...)` | Maior / menor valor |
| `ROUND(valor, 2)` | Arredonda para 2 casas decimais |

**Média, maior e menor salário**
```sql
SELECT ROUND(AVG(salario), 2) AS media, MAX(salario) AS maior, MIN(salario) AS menor
  FROM funcionario;
```

**Total da folha de pagamento**
```sql
SELECT SUM(salario) AS total_folha FROM funcionario WHERE status = 'ATIVO';
```

**GROUP BY: quantos funcionários em cada departamento**
```sql
SELECT d.nome, COUNT(f.id_funcionario) AS qtd
  FROM departamento d
  LEFT JOIN funcionario f ON f.id_departamento = d.id_departamento
 GROUP BY d.id_departamento, d.nome;
```

**HAVING: só departamentos com mais de 3 funcionários**
```sql
SELECT d.nome, COUNT(f.id_funcionario) AS qtd
  FROM departamento d
  INNER JOIN funcionario f ON f.id_departamento = d.id_departamento
 GROUP BY d.id_departamento, d.nome
HAVING COUNT(f.id_funcionario) > 3;
```

> **Diferença entre WHERE e HAVING:** o `WHERE` filtra **linhas antes** de agrupar; o `HAVING` filtra **grupos depois** do `GROUP BY`.

---

## 7. Subconsultas

Uma consulta dentro da outra, entre parênteses.

**Quem ganha acima da média**
```sql
SELECT nome, salario FROM funcionario
 WHERE salario > (SELECT AVG(salario) FROM funcionario);
```

**Quem não está em nenhum projeto**
```sql
SELECT nome FROM funcionario
 WHERE id_funcionario NOT IN (SELECT id_funcionario FROM alocacao);
```

---

## 8. Inserir, alterar e excluir

| Comando | O que faz |
|---|---|
| `INSERT INTO ... VALUES ...` | Adiciona uma linha |
| `UPDATE ... SET ... WHERE ...` | Altera linhas existentes |
| `DELETE FROM ... WHERE ...` | Apaga linhas |

> ⚠️ **Sempre use `WHERE` no `UPDATE` e no `DELETE`.** Sem `WHERE`, o comando altera ou apaga **a tabela inteira**.

**Adicionar um telefone**
```sql
INSERT INTO telefone_funcionario (id_funcionario, numero, tipo)
VALUES (1, '77988887777', 'CELULAR');
```

**Mudar o status de um funcionário**
```sql
UPDATE funcionario SET status = 'AFASTADO' WHERE id_funcionario = 18;
```

**Apagar o telefone adicionado acima**
```sql
DELETE FROM telefone_funcionario WHERE numero = '77988887777';
```

---

## 9. Mostrando as regras de negócio (erros de propósito)

Estes comandos **devem dar erro**. É assim que se mostra que o banco protege os dados.

| Comando | Erro esperado |
|---|---|
| `UPDATE funcionario SET salario = 20000 WHERE id_funcionario = 4;` | `RN03: salario fora da faixa salarial do cargo` |
| `INSERT INTO ferias (id_funcionario, data_inicio, data_fim) VALUES (17, '2026-12-01', '2026-12-20');` | `RN05: ferias somente apos 12 meses de admissao` |
| `DELETE FROM departamento WHERE id_departamento = 1;` | Erro de chave estrangeira: o departamento tem funcionários |

Depois de um `UPDATE` de salário válido, o gatilho grava sozinho no histórico:
```sql
UPDATE funcionario SET salario = 4100 WHERE id_funcionario = 4;
SELECT * FROM historico_salarial;
```

---

## 10. Erros comuns

| Mensagem | Causa | Como resolver |
|---|---|---|
| `#1054 - Coluna 'X' desconhecida` | Nome de coluna errado, ou um valor colocado no lugar da coluna (ex.: `SELECT John`). | Confira os nomes na seção 1. Para filtrar por valor, use `WHERE`. |
| `#1146 - Tabela 'X' não existe` | Nome da tabela errado, ou banco não selecionado. | Clique no banco `gestao_funcionarios` na esquerda antes de abrir a aba SQL. |
| `#1064 - Você tem um erro de sintaxe` | Falta vírgula, aspas ou parêntese, ou há uma palavra escrita errado. | Confira vírgulas entre as colunas e aspas simples nos textos. |
| `#1062 - Entrada duplicada` | Tentou inserir um valor que já existe numa coluna única (CPF, e-mail). | Use outro valor. |
| `#1451 - Cannot delete or update a parent row` | Tentou apagar algo que outra tabela usa. | É a regra RN12 funcionando. |

---

## 11. As 17 consultas do trabalho

Todas estão prontas no arquivo [`sql/03_consultas.sql`](sql/03_consultas.sql).

| Código | O que mostra | Tipo |
|---|---|---|
| S1 | Funcionários ativos em ordem alfabética | Simples |
| S2 | Admitidos a partir de 2022 | Simples |
| S3 | Salário entre R$ 3.000 e R$ 6.000 | Simples |
| S4 | Projetos em andamento | Simples |
| S5 | Cargos com teto acima de R$ 7.000 | Simples |
| J1 | Funcionário com cargo e departamento | JOIN |
| J2 | Gerente de cada departamento | JOIN |
| J3 | Equipe de cada projeto | JOIN |
| J4 | Dependentes e o funcionário responsável | JOIN |
| J5 | Estagiários com instituição e curso | JOIN |
| G1 | Funcionários por departamento | GROUP BY |
| G2 | Horas e pessoas por projeto | GROUP BY |
| A1 | Média, maior e menor salário | Agregação |
| A2 | Total da folha de pagamento | Agregação |
| Q1 | Quem ganha acima da média | Subconsulta |
| Q2 | Quem não está em nenhum projeto | Subconsulta |
| H1 | Departamentos com mais de 3 funcionários | HAVING |

> Para voltar o banco ao estado original depois de testar, basta importar o `gestao_funcionarios_completo.sql` de novo.
