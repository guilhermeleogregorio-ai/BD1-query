-- 1. Liste o nome, o RA, o e-mail e a data de nascimento dos alunos.
SELECT nome,ra,email, data_nascimento FROM aluno;
-- 2. Liste o id, o nome e a descrição dos cursos pertencentes aos
-- departamentos 2 ou 3.
SELECT id,nome, descricao FROM curso WHERE id IN (1,3);
-- 3. Liste o nome, data de nascimento, sexo e situação dos alunos do sexo
-- feminino que que nasceram entre 2001 e 2002 e que estão na situação
-- Cursando ou Formado.
SELECT nome,data_nascimento, sexo, situacao FROM aluno WHERE sexo = 'F' AND data_nascimento BETWEEN '2001-01-01' AND '2002-12-31';
-- 4. Liste o RA, nome, id do curso, ano e semestre de ingresso dos alunos
-- com ano de ingresso maior ou igual ao primeiro semestre de 2002 e
-- que estejam no curso 1 ou 3. Ordene por curso, seguido de ano e
-- semestre de ingresso decrescentemente.
SELECT ra,nome,id_curso, ano_ingresso, semestre_ingresso FROM aluno WHERE ano_ingresso >= 2002 AND id_curso IN (1,3)
ORDER BY id_curso, ano_ingresso , semestre_ingresso;
-- 5. Liste os nomes e RAs dos alunos que estão sem e-mails cadastrados.
SELECT ra FROM aluno WHERE email IS NULL;

-- 6. Liste os nomes e e-mails dos alunos cujos nomes começam com ‘Ca’ e
-- que possuem e-mails cadastrados.
SELECT nome,email, ra FROM aluno WHERE nome LIKE 'Ca%' AND email IS NOT NULL;

-- 7. Liste os nomes dos alunos que tenham ‘li’ como o terceiro e quarto
-- caracteres de seu nome ou que a penúltima letra do nome seja ‘r’.
SELECT nome FROM aluno WHERE nome LIKE '__li%' OR nome LIKE '%r_';

-- 8. Exiba o tamanho do nome, os 5 primeiros caracteres do nome, o
-- número de créditos e o id do departamento das disciplinas que
-- tenham entre 60 e 80 créditos e que pertençam aos departamentos 2
-- ou 3;
SELECT LENGTH(nome), SUBSTRING(nome, 1,5) FROM disciplina WHERE creditos BETWEEN 60 AND 80  AND id IN (2,3);
-- RECUPERAÇÃO DE DADOS – EXERCÍCIOS
-- 43
-- 9. Concatene a sigla da disciplina com o seu nome, separando por um
-- hífen. Chame a coluna de Sigla_Nome (Ex: “CAL1 – Cálculo 1”)
SELECT CONCAT (sigla,'-',nome) AS Sigla_nome FROM disciplina;

-- 10. Liste todas as colunas dos departamentos. Para os departamentos que
-- não possuírem professor responsável, exiba “0” ao invés de nulo na
-- coluna referente ao responsável.
SELECT * ,COALESCE(id_prof_responsavel,0) AS id_prof_responsavel FROM departamento WHERE id_prof_responsavel IS NULL;
-- 11. Exiba o id do departamento, nome, salário e salário com aumento de
-- 30% (exibido como inteiro) para cada professor. Apelide a coluna de
-- “Salário Reajustado” e ordene os resultados por departamento e, em
-- seguida, por salário decrescentemente;
SELECT id_departamento,nome, salario , CAST (salario * 1.30 AS INTEGER ) AS  "Salário Reajustado" FROM professor 
ORDER BY id_departamento ASC , "Salário Reajustado" DESC;
-- 12. Liste a sigla, nome, créditos e o número de aulas relativos das
-- disciplinas. O número de aulas deve ser calculado conforme a tabela a
-- seguir e, caso não se enquadre em nada, o número de aulas deve ser 0.
SELECT sigla,nome,creditos, 
	CASE creditos 
			WHEN 40 THEN 20
			WHEN 60 THEN 3
			WHEN 80 THEN 4
			WHEN 100 THEN 5
			ELSE 0
		END AS "número de aulas"
	FROM disciplina;
