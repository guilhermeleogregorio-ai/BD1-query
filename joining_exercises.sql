-- 1) Liste o id, nome e descrição dos cursos, bem como o id e nome dos
-- departamentos a que pertencem.
SELECT c.id AS id_curso ,c. nome AS nome_curso ,c.descricao, d.id  AS id_depto , d.nome AS nome_depto 
	FROM curso c INNER JOIN departamento d
		ON 	c.id_departamento = d.id ;
		
-- 2) Liste o id e nome dos departamentos, bem como a sigla, nome e número de
-- créditos das disciplinas que oferecem. Considere apenas o Departamento
-- de Computação e o Departamento de Matemática na listagem. Ordene os
-- resultados por nome de departamento e, em seguida, por sigla do curso.
SELECT de.id AS id_depto , de.nome AS nome_depto , di.sigla AS disciplina_sigla , di.nome AS nome_disciplina, di.creditos
	FROM departamento de INNER JOIN disciplina di 
		ON di.id_departamento = de.id AND de.nome in ('Departamento de Computação', 'Departamento de Matemática')
ORDER BY de.nome, di.sigla;

-- 3) Liste o nome dos professores e o nome, data de nascimento e grau de
-- parentesco de seus dependentes. Ordene os resultados por nome de
-- professor e, em seguida, por data de nascimento do dependente
-- decrescentemente.
SELECT p.id AS id_professor, d.nome AS nome_dependente , d.data_nascimento, d.grau_parentesco 
	FROM professor p INNER JOIN dependente d
	ON d.id_professor = p.id 
ORDER BY p.nome, d.data_nascimento DESC;

-- 4) Liste o nome dos professores e o nome, data de nascimento e grau de
-- parentesco de seus dependentes. Ordene os resultados por nome de
-- professor e, em seguida, por nome do dependente. Inclua na listagem todos
-- os professores, mesmo os que não possuem dependentes.
SELECT p.nome AS nome_professor, d.nome AS nome_dependente , d.data_nascimento, d.grau_parentesco 
	FROM professor p LEFT JOIN dependente d 
	ON d.id_professor = p.id
ORDER BY p.nome, d.nome;

-- 5) Liste o id, ano e semestre das turmas, bem como o nome do professor que a
-- ministrou, além da sigla e do nome da disciplina oferecida na turma.
SELECT t.id ,t.ano ,t.semestre, p.nome AS nome_professor ,d.sigla, d.nome AS nome_disciplina
	FROM turma t INNER JOIN professor p ON t.id_professor = p.id 
	INNER JOIN disciplina d ON t.id_disciplina = d.id;

-- 6) Liste o id, a sigla e o nome das disciplinas, além da sigla e nome das
-- disciplinas que são seus pré-requisitos. Ordene os resultados por nome da
-- disciplina e, em seguida, por nome da disciplina que é pré-requisito.
-- 32
SELECT d.id, d.sigla AS sigla_disc, d.nome AS nome_disciplina , 
	pre.sigla AS sigla_prereq , pre.nome AS nome_prereq
	FROM disciplina_prerequisito dp INNER JOIN disciplina d 
	ON dp.id_disciplina = d.id
	JOIN disciplina pre ON dp.id_prerequisito = pre.id
ORDER BY nome_disciplina,nome_prereq;

-- 7) Liste a sigla e nome da disciplina Banco de Dados I, o RA, nome e situação
-- dos alunos que a cursaram, bem como o id da turma, ano e semestre em que
-- cursaram a disciplina, além de suas médias e frequências. Ordene os
-- resultados por média obtida, de forma decrescente.
SELECT d.sigla, d.nome AS nome_disciplina , a.ra , a.nome, a.situacao ,t.id AS id_turma ,t.ano ,t.semestre,
m.media , m.frequencia 
	FROM matriculado m , aluno a, turma t, disciplina d
	WHERE m.id_aluno = a.id AND m.id_turma = t.id
	AND t.id_disciplina = d.id AND d.nome = 'Banco de Dados I'
	ORDER BY media DESC;


-- 8) Para as disciplinas pertencentes ao curso Licenciatura em Matemática, liste a
-- sigla e o nome da disciplina, o nome do departamento a que pertence a
-- disciplina, o id, ano e semestre das turmas oferecidas, o nome do professor
-- que a ministrou, o RA e nome dos alunos que as cursaram, além da média e
-- frequência obtidas por eles. Deixe na listagem somente os alunos que
-- obtiveram média >= 6,0 e frequência >= 75,0. Ordene os resultados por
-- sigla da disciplina e, em seguida, por nome do aluno.
SELECT d.sigla, d.nome AS nome_disciplina , de.nome AS nome_departamento , t.id ,t.ano ,t.semestre ,
p.nome AS nome_professor , a.ra AS ra_aluno , a.nome AS nome_aluno ,m.media, m.frequencia
	FROM disciplina d INNER JOIN departamento de
	ON d.id_departamento = de.id  
	INNER JOIN curso c ON c.id_departamento = de.id
	INNER JOIN turma t ON t.id_disciplina = d.id
	INNER JOIN professor p ON t.id_professor = p.id
	INNER JOIN matriculado m ON m.id_turma = t.id
	INNER JOIN aluno a ON m.id_aluno = a.id
	WHERE c.nome ='Licenciatura em Matemática'  
	AND m.media >= 6 AND m.frequencia >= 75 
ORDER BY d.sigla, a.nome;

-- 9) Liste o nome do curso e a quantidade de alunos de cada curso.
SELECT c.nome AS nome_curso , COUNT(*) AS qtde_alunos 
	FROM curso c INNER JOIN aluno a ON a.id_curso = c.id 
	GROUP BY c.nome;
	
-- 10) Liste o nome do departamento e a soma salarial dos professores de cada
-- departamento. Deixe na listagem somente os departamentos cuja soma
-- salarial ultrapasse 28.600,00.
select d.nome, sum(salario) as total_sal
  from departamento d join professor p 
    on p.id_departamento = d.id
 group by d.nome
having sum(salario) > 28600;

-- 11) DESAFIO: Liste o nome e a data de nascimento dos alunos que nasceram na
-- mesma data.
select a.nome, a.data_nascimento, b.nome, b.data_nascimento 
  from aluno a join aluno b 
    on a.data_nascimento = b.data_nascimento
   and a.nome <> b.nome;
