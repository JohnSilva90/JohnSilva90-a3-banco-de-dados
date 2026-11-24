# Passo a passo: como abrir e executar o banco de dados

Guia para o dia da apresentação. Siga na ordem.

## Qual programa usar?

| Programa | Para que serve | Executa o banco? |
|---|---|---|
| **XAMPP** (phpMyAdmin) | Opção principal. Já costuma estar instalado nos computadores da faculdade. | Sim |
| **MySQL Workbench** | Opção alternativa, se o XAMPP der problema. | Sim |
| **VS Code** ou **Bloco de Notas** | Só para **ler** o código do arquivo `.sql`. | Não |

> O arquivo que vai ser usado é sempre o **`sql/gestao_funcionarios_completo.sql`**. Ele cria o banco, as 12 tabelas, insere os dados e roda as consultas de uma vez.

---

## Passo 1: baixar os arquivos do GitHub

1. Acesse **github.com/JohnSilva90/johnsilva90-a3-banco-de-dados**.
2. Clique no botão verde **`<> Code`**.
3. Clique em **Download ZIP**.
4. Vá na pasta **Downloads**, clique com o botão direito no arquivo `.zip` e escolha **Extrair tudo**.
5. Dentro da pasta extraída, o arquivo está em **`sql/gestao_funcionarios_completo.sql`**.

---

## Opção 1: XAMPP + phpMyAdmin (recomendada)

### 1.1 Se o XAMPP ainda não estiver instalado

1. Acesse **apachefriends.org** e baixe o XAMPP para Windows.
2. Execute o instalador e clique em **Next** em todas as telas. Pode deixar as opções padrão.
3. Ao final, marque **"Do you want to start the Control Panel now?"** e clique em **Finish**.

> Se o XAMPP já estiver no computador, pule para o passo 1.2.

### 1.2 Ligar o banco de dados

1. Abra o **XAMPP Control Panel** (procure "XAMPP" no menu Iniciar).
2. Na linha **Apache**, clique em **Start**.
3. Na linha **MySQL**, clique em **Start**.
4. As duas linhas devem ficar **verdes**. Se alguma ficar vermelha, veja a seção **Problemas comuns**.

### 1.3 Importar o banco

1. Abra o navegador e acesse: **`http://localhost/phpmyadmin`**
2. **Atenção: não clique em nenhum banco na lista da esquerda.** Fique na tela inicial.
3. Clique na aba **Importar** (no topo).
4. Clique em **Escolher arquivo** e selecione **`gestao_funcionarios_completo.sql`**.
5. Role a página até o final e clique em **Importar** (ou **Executar**).
6. Deve aparecer uma mensagem verde de sucesso.
7. Na lista da esquerda vai aparecer o banco **`gestao_funcionarios`**. Clique nele para ver as 12 tabelas.

### 1.4 Rodar uma consulta na apresentação

1. Clique no banco **`gestao_funcionarios`** na lista da esquerda.
2. Clique na aba **SQL** (no topo).
3. Abra o arquivo **`sql/03_consultas.sql`** no Bloco de Notas ou no VS Code, copie a consulta desejada e cole no campo de texto.
4. Clique em **Executar** (canto inferior direito).
5. O resultado aparece em forma de tabela.

---

## Opção 2: MySQL Workbench

### 2.1 Se o MySQL ainda não estiver instalado

1. Acesse **dev.mysql.com/downloads/installer** e baixe o **MySQL Installer for Windows**.
2. No instalador, escolha **Developer Default** (ou marque pelo menos **MySQL Server** e **MySQL Workbench**).
3. Quando pedir, crie uma **senha para o usuário root** e **anote**.
4. Conclua a instalação.

### 2.2 Executar o banco

1. Abra o **MySQL Workbench**.
2. Clique na conexão **Local instance MySQL** e digite a senha do root.
3. Menu **File → Open SQL Script…** e escolha **`gestao_funcionarios_completo.sql`**.
4. Clique no ícone de **raio ⚡** (o primeiro, sem o cursor). Ele executa o script inteiro.
5. Os resultados das consultas aparecem em abas na parte de baixo.
6. Para rodar só uma consulta: selecione o trecho dela com o mouse e clique no raio ⚡ de novo.

---

## Roteiro da demonstração

> Explicação de cada comando (SELECT, FROM, WHERE, ORDER BY, JOIN...) e erros comuns: [COMANDOS_SQL.md](COMANDOS_SQL.md)

Depois de importar o banco, na aba **SQL** (phpMyAdmin) ou no Workbench:

**1. Funcionários com cargo e departamento (JOIN)**
```sql
SELECT f.nome AS funcionario, c.titulo AS cargo, d.nome AS departamento
  FROM funcionario f
  INNER JOIN cargo c ON c.id_cargo = f.id_cargo
  INNER JOIN departamento d ON d.id_departamento = f.id_departamento
 ORDER BY d.nome, f.nome;
```

**2. Quem ganha acima da média (subconsulta)**
```sql
SELECT nome, salario
  FROM funcionario
 WHERE salario > (SELECT AVG(salario) FROM funcionario)
 ORDER BY salario DESC;
```

**3. Departamentos com mais de 3 funcionários (HAVING)**
```sql
SELECT d.nome AS departamento, COUNT(f.id_funcionario) AS qtd_funcionarios,
       ROUND(AVG(f.salario), 2) AS media_salarial
  FROM departamento d
  INNER JOIN funcionario f ON f.id_departamento = d.id_departamento
 GROUP BY d.id_departamento, d.nome
HAVING COUNT(f.id_funcionario) > 3;
```

**4. Mostrar uma regra de negócio funcionando.** Este comando **deve dar erro** de propósito, com a mensagem `RN03: salario fora da faixa salarial do cargo`:
```sql
UPDATE funcionario SET salario = 20000 WHERE id_funcionario = 4;
```

**5. Histórico salarial gravado automaticamente pelo gatilho**
```sql
SELECT * FROM historico_salarial;
```

---

## Problemas comuns

| Problema | O que fazer |
|---|---|
| **MySQL não fica verde no XAMPP** | Outro programa está usando a porta 3306 (às vezes um MySQL já instalado). Feche o outro programa ou reinicie o computador e tente de novo. Se continuar, use o MySQL Workbench. |
| **Apache não fica verde no XAMPP** | Outro programa está usando a porta 80 (às vezes o Skype ou o IIS). Feche o programa e clique em Start de novo. |
| **"Acesso negado" ao abrir o XAMPP** | Clique com o botão direito no XAMPP Control Panel e escolha **Executar como administrador**. |
| **`localhost/phpmyadmin` não abre** | Confira se o **Apache** e o **MySQL** estão verdes no XAMPP. |
| **Erro ao importar** | Confira se **nenhum banco estava selecionado** na esquerda antes de clicar em Importar. Depois, importe de novo: o script apaga e recria o banco sozinho, então pode repetir sem problema. |
| **Quero começar do zero** | Basta importar o `gestao_funcionarios_completo.sql` de novo. |
| **Sem internet na faculdade** | Leve o arquivo também num **pendrive**. O XAMPP funciona sem internet. |

---

Dúvidas? Fale com o John.
