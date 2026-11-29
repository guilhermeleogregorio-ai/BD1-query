-- 1. Liste a quantidade de professores que nasceram antes de 01/01/1980.
SELECT count(*) AS total_professor FROM professor WHERE data_nascimento < '1980-01-01';
-- 2. Liste a quantidade de alunos de cada sexo.
SELECT sexo,count(*) AS quantidade_alunos FROM aluno GROUP BY sexo;
-- 3. Liste o id da turma, a maior e a menor média de notas para cada
-- turma. Ordene os resultados por id de turma.
SELECT id_turma, MAX(media) AS maior_media, MIN(media) AS menor_media FROM matriculado 
GROUP BY id_turma 
	ORDER BY id_turma;
-- 4. Liste o ano de ingresso, o sexo, além da maior e da menor data de
-- nascimento dos alunos de cada sexo por ano de ingresso. Ordene os
-- resultados por ano de ingresso e, em seguida, por sexo.
SELECT ano_ingresso, sexo, MAX(data_nascimento) AS maior_data_nasc , MIN (data_nascimento) AS menor_data_nasc 
FROM aluno 
GROUP BY ano_ingresso, sexo
	ORDER BY ano_ingresso , sexo;
-- 5. Liste o id do departamento e a soma salarial dos professores dos
-- departamentos 1 ou 2. Ordene os resultados por ordem decrescente
-- de folha salarial de departamento.
SELECT id_departamento , SUM(salario) AS soma_salario 
	FROM professor WHERE id_departamento IN(1,2)
GROUP BY id_departamento
 	ORDER BY soma_salario DESC;
-- 6. Liste a média de frequência de cada turma considerando apenas as
-- turmas que possuem uma média de frequência maior ou igual a 80.0.
-- Ordene os resultados por média de frequência decrescentemente.
SELECT id_turma , ROUND(AVG(frequencia),2) AS media_freq FROM matriculado 
GROUP BY id_turma
	HAVING AVG (frequencia) >= 80.0
	ORDER BY media_freq DESC;
-- 7. Lista o id do curso e a quantidade de alunos em situação Cursando de
-- cada curso. Considere apenas os cursos com menos de 15 alunos.
SELECT id_curso , COUNT(*) AS qdte_aluno 
	FROM aluno WHERE situacao = 'Cursando' 
GROUP BY id_curso
	HAVING COUNT(*) < 15 ;
-- 8. Liste o id do professor e a média de idade de seus dependentes.
-- Deixe na listagem apenas os professores cuja média de idade de seus
-- dependentes seja maior que 18. Ordene os resultados por média de
-- idade. 
SELECT id_professor, ROUND(CAST(AVG(TRUNC(current_date - data_nascimento)/365)AS numeric), 2) AS media_idade 
	FROM dependente 
GROUP BY id_professor 
	HaVING ROUND(CAST(AVG(TRUNC(current_date - data_nascimento)/365)AS numeric), 2) > 18 
ORDER BY media_idade;

select id_professor, 
       round(cast(avg(trunc(current_date - data_nascimento)/365) as numeric), 2) as media_idade
  from dependente
  group by id_professor 
 having round(cast(avg(trunc(current_date - data_nascimento)/365) as numeric), 2) > 18
  order by media_idade;
