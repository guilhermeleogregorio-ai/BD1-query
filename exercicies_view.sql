-- 1) Crie uma visão chamada V_PROF_SALANUAL que liste o nome, o e-mail
-- e o salário anual (salário x 12) dos professores. Consulte a visão criada.
CREATE VIEW V_PROF_SALANUAL AS SELECT nome,email,salario * 12 AS sal_anual
	FROM professor ;

SELECT * FROM V_PROF_SALANUAL;

-- 2) Crie uma visão chamada V_ALUNO_IDADE que liste o nome, a data de
-- nascimento e a idade dos alunos. A idade deve ser calculada em função
-- da data de nascimento. Consulte a visão criada.
CREATE VIEW V_ALUNO_IDADE AS SELECT nome,data_nascimento, TRUNC((current_date - data_nascimento)/365) AS idade
	FROM aluno;

SELECT * FROM V_ALUNO_IDADE;
	
-- 3) Modifique a visão V_ALUNO_IDADE, incluindo o RA do aluno como
-- sendo a última coluna da view. Consulte novamente a visão.
CREATE OR REPLACE VIEW V_ALUNO_IDADE AS SELECT nome,data_nascimento, TRUNC((current_date - data_nascimento)/365) AS idade, ra
	FROM aluno;

SELECT * FROM V_ALUNO_IDADE;
-- 4) Crie uma visão chamada V_DISCIPLINA_COMP que liste id, sigla, nome
-- e id_departamento das disciplinas que pertencem ao Departamento 1
-- (Computação). Ative a restrição que verifica o domínio da view em
-- operações DML feitas por meio dela. Consulte a visão criada.
CREATE VIEW V_DISCIPLINA_COMP AS SELECT id,sigla,nome,id_departamento FROM disciplina 
	WHERE id_departamento = 1 WITH CHECK OPTION;
	
SELECT * FROM V_DISCIPLINA_COMP;
-- 5) Insira, por meio da view V_DISCIPLINA_COMP, uma nova disciplina com
-- os seguintes valores:
-- id: 21, sigla: 'PRW1’, nome: 'Programação para Web I’, id_departamento: 1

INSERT INTO V_DISCIPLINA_COMP VALUES(21, 'PRW1','Programação para Web I',1);

SELECT * FROM V_DISCIPLINA_COMP;

-- 6) Tente atualizar a disciplina recém-inserida (id 21), alterando o id do
-- departamento dela para o 2. Deu certo?
UPDATE V_DISCIPLINA_COMP SET id_departamento =  2 WHERE sigla ='PRW1' ; 
SELECT * FROM V_DISCIPLINA_COMP;

-- 7) Agora tente inserir uma nova disciplina por meio da view, com os valores
-- a seguir, e verifique se deu certo:
-- id: 22, sigla: ‘PRW2’, nome: 'Programação para Web II’, id_departamento: 2
INSERT INTO V_DISCIPLINA_COMP VALUES(22, 'PRW2','Programação para Web II', 2);

SELECT * FROM V_DISCIPLINA_COMP;

-- 8) Crie uma visão chamada V_PROF_DEPENDENTE que liste o id e nome
-- dos professores e a quantidade de seus dependentes. Chame as colunas
-- de id_prof, nome_prof e qtde_dep, respectivamente.
CREATE OR REPLACE VIEW V_PROF_DEPENDENTE AS SELECT p.id AS id_prof , p.nome AS nome_prof,
	COUNT(*) AS qtde_dep 
		FROM 	professor p INNER JOIN dependente d ON d.id_professor  = p.id
		GROUP BY p.id,p.nome;

 
select * from V_PROF_DEPENDENTE;

-- 9) Crie uma visão chamada V_DISCIPLINA_PREREQ que liste a sigla, nome
-- e número de créditos das disciplinas, além da sigla e nome das
-- disciplinas que são pré-requisitos delas. Chame as colunas de sigla,
-- nome, creditos, sigla_prereq e nome_prereq, respectivamente.

create or replace view v_disciplina_prereq(sigla, nome, creditos, sigla_prereq, nome_prereq) as
select d1.sigla, d1.nome, d1.creditos, d2.sigla, d2.nome
	  from disciplina_prerequisito p, disciplina d1, disciplina d2  
	 where p.id_disciplina = d1.id and p.id_prerequisito = d2.id
	 order by d1.nome, d2.nome;
	 
select * from v_disciplina_prereq;
-- 10) Crie uma visão chamada V_DEP_PROF_DISC_SEM_PRE que liste o nome
-- do departamento, o nome do professor, a sigla e nome da disciplina, e o
-- período em que foram ministradas. Considere somente as disciplinas
-- que não possuem pré-requisitos. O período deve ser a concatenação de
-- ano com ‘/’ com semestre. Chame as colunas de depto_nome, prof_nome,
-- disc_sigla, disc_nome e período, respectivamente.
create or replace view v_dep_prof_disc_sem_pre(depto_nome, prof_nome, disc_sigla, disc_nome, periodo) as
	select de.nome, p.nome, d.sigla, d.nome, t.ano || '/' || t.semestre
	  from turma t join professor p on t.id_professor = p.id
	  join disciplina d on t.id_disciplina = d.id
	  join departamento de on p.id_departamento = de.id
	 where not exists (select 1 from disciplina_prerequisito pre
					    where pre.id_disciplina = d.id)
-- 11) Elimine a visão de nome V_PROF_SALANUAL
drop view v_prof_salanual;
