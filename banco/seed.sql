PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- 1. NIVEL_ACESSO (5 registros)
INSERT INTO NIVEL_ACESSO (id, descricao, criar_msm, dist_msm, resp_msm, criar_aviso, aval_aviso, rcb_aviso) VALUES
(1, 'Diretor', 0, 1, 1, 1, 1, 1),
(2, 'Coordenador', 0, 1, 1, 1, 1, 1),
(3, 'Professor', 0, 0, 1, 1, 0, 1),
(4, 'Responsavel', 1, 0, 0, 0, 0, 1),
(5, 'Aluno', 0, 0, 0, 0, 0, 1);

-- 2. PESSOA (15 registros para sustentar as 3 especializações com 5 registros cada)
INSERT INTO PESSOA (id, usuario, email, nome, cpf, telefone, senha_hash, nivel_acesso_id) VALUES
(1, 'aluno.lucas', 'lucas@escola.edu.br', 'Lucas Silva', '11111111101', '61999990001', 'hash_senha_01', 5),
(2, 'aluno.mariana', 'mariana@escola.edu.br', 'Mariana Costa', '11111111102', '61999990002', 'hash_senha_02', 5),
(3, 'aluno.pedro', 'pedro@escola.edu.br', 'Pedro Henrique', '11111111103', '61999990003', 'hash_senha_03', 5),
(4, 'aluno.julia', 'julia@escola.edu.br', 'Júlia Almeida', '11111111104', '61999990004', 'hash_senha_04', 5),
(5, 'aluno.gabriel', 'gabriel@escola.edu.br', 'Gabriel Rocha', '11111111105', '61999990005', 'hash_senha_05', 5),
(6, 'resp.carlos', 'carlos.silva@email.com', 'Carlos Silva', '22222222201', '61988880001', 'hash_senha_06', 4),
(7, 'resp.ana', 'ana.costa@email.com', 'Ana Paula Costa', '22222222202', '61988880002', 'hash_senha_07', 4),
(8, 'resp.roberto', 'roberto.h@email.com', 'Roberto Henrique', '22222222203', '61988880003', 'hash_senha_08', 4),
(9, 'resp.fernanda', 'fernanda.a@email.com', 'Fernanda Almeida', '22222222204', '61988880004', 'hash_senha_09', 4),
(10, 'resp.marcos', 'marcos.rocha@email.com', 'Marcos Rocha', '22222222205', '61988880005', 'hash_senha_10', 4),
(11, 'dir.helena', 'helena.dir@escola.edu.br', 'Helena Martins', '33333333301', '61977770001', 'hash_senha_11', 1),
(12, 'coord.ricardo', 'ricardo.coord@escola.edu.br', 'Ricardo Mendes', '33333333302', '61977770002', 'hash_senha_12', 2),
(13, 'prof.camila', 'camila.prof@escola.edu.br', 'Camila Nogueira', '33333333303', '61977770003', 'hash_senha_13', 3),
(14, 'prof.thiago', 'thiago.prof@escola.edu.br', 'Thiago Barbosa', '33333333304', '61977770004', 'hash_senha_14', 3),
(15, 'prof.patricia', 'patricia.prof@escola.edu.br', 'Patrícia Lima', '33333333305', '61977770005', 'hash_senha_15', 3);

-- 3. ALUNO (5 registros)
INSERT INTO ALUNO (pessoa_id, matricula, serie) VALUES
(1, '20260001', '6º Ano'),
(2, '20260002', '7º Ano'),
(3, '20260003', '8º Ano'),
(4, '20260004', '9º Ano'),
(5, '20260005', '1º Ano EM');

-- 4. RESPONSAVEL (5 registros)
INSERT INTO RESPONSAVEL (pessoa_id, telefone_emergencia) VALUES
(6, '61988881111'),
(7, '61988882222'),
(8, '61988883333'),
(9, '61988884444'),
(10, '61988885555');

-- 5. PARENTESCO (5 registros)
INSERT INTO PARENTESCO (aluno_id, responsavel_id, grau_parentesco) VALUES
(1, 6, 'Pai'),
(2, 7, 'Mãe'),
(3, 8, 'Pai'),
(4, 9, 'Mãe'),
(5, 10, 'Tutor Legal');

-- 6. FUNCIONARIO (5 registros)
INSERT INTO FUNCIONARIO (pessoa_id, registro_funcional, tipo) VALUES
(11, 'FUNC-001', 'DIRETOR'),
(12, 'FUNC-002', 'CORDENADOR'),
(13, 'FUNC-003', 'PROFESSOR'),
(14, 'FUNC-004', 'PROFESSOR'),
(15, 'FUNC-005', 'PROFESSOR');

-- 7. TURMA (5 registros)
INSERT INTO TURMA (id, nome, ano, sala, inicio_vigencia, fim_vigencia) VALUES
(1, '6º Ano A', 2026, 'Sala 101', '2026-02-02', '2026-12-18'),
(2, '7º Ano A', 2026, 'Sala 102', '2026-02-02', '2026-12-18'),
(3, '8º Ano B', 2026, 'Sala 201', '2026-02-02', '2026-12-18'),
(4, '9º Ano A', 2026, 'Sala 202', '2026-02-02', '2026-12-18'),
(5, '1º Ano EM - A', 2026, 'Sala 301', '2026-02-02', '2026-12-18');

-- 8. DISCIPLINA (5 registros)
INSERT INTO DISCIPLINA (id, nome, codigo) VALUES
(1, 'Matemática', 'MAT101'),
(2, 'Língua Portuguesa', 'POR102'),
(3, 'Ciências', 'CIE103'),
(4, 'História', 'HIS104'),
(5, 'Geografia', 'GEO105');

-- 9. ALUNO_TURMA (5 registros)
INSERT INTO ALUNO_TURMA (aluno_id, turma_id, data_matricula, status_matricula) VALUES
(1, 1, '2026-01-15', 'MATRICULADO'),
(2, 2, '2026-01-16', 'MATRICULADO'),
(3, 3, '2026-01-17', 'MATRICULADO'),
(4, 4, '2026-01-18', 'MATRICULADO'),
(5, 5, '2026-01-19', 'MATRICULADO');

-- 10. OFERTA_ACADEMICA (5 registros)
INSERT INTO OFERTA_ACADEMICA (id, turma_id, disciplina_id, professor_id, dias, turnos, horarios, hora_inicio, hora_fim) VALUES
(1, 1, 1, 13, 'SEGUNDA', 'MANHA', '1', '07:30:00', '08:20:00'),
(2, 2, 2, 14, 'TERCA', 'MANHA', '2', '08:20:00', '09:10:00'),
(3, 3, 3, 15, 'QUARTA', 'MANHA', '3', '09:30:00', '10:20:00'),
(4, 4, 4, 13, 'QUINTA', 'TARDE', '1', '13:30:00', '14:20:00'),
(5, 5, 5, 14, 'SEXTA', 'TARDE', '2', '14:20:00', '15:10:00');

-- 11. NOTA (5 registros)
INSERT INTO NOTA (id, oferta_academica_id, aluno_id, valor_nota, nome_avaliacao, data_lancamento) VALUES
(1, 1, 1, 8.50, 'Prova Bimestral 1', '2026-04-10 10:00:00'),
(2, 2, 2, 9.25, 'Redação Avaliativa', '2026-04-11 11:30:00'),
(3, 3, 3, 7.00, 'Trabalho de Laboratório', '2026-04-12 09:15:00'),
(4, 4, 4, 8.75, 'Seminário História', '2026-04-13 15:00:00'),
(5, 5, 5, 9.50, 'Prova Bimestral 1', '2026-04-14 16:20:00');

-- 12. FREQUENCIA (5 registros)
INSERT INTO FREQUENCIA (id, oferta_academica_id, aluno_id, data_aula, status_presenca) VALUES
(1, 1, 1, '2026-04-06', 'PRESENTE'),
(2, 2, 2, '2026-04-07', 'PRESENTE'),
(3, 3, 3, '2026-04-08', 'AUSENTE'),
(4, 4, 4, '2026-04-09', 'JUSTIFICADO'),
(5, 5, 5, '2026-04-10', 'PRESENTE');

-- 13. AVISO (5 registros)
INSERT INTO AVISO (id, autor_id, titulo, descricao, formato, url, exige_autorizacao, nivel_urgencia, data_criacao, data_publicacao, status) VALUES
(1, 11, 'Reunião Geral de Pais e Mestres', 'Convocamos todos os responsáveis para reunião bimestral no auditório.', 'TEXTO', NULL, 0, 'ALTA', '2026-04-15 08:00:00', '2026-04-15 08:05:00', 'PUBLICADO'),
(2, 13, 'Feira de Ciências 2026', 'Inscrições abertas para os projetos da Feira de Ciências.', 'DOCUMENTO', 'https://escola.edu.br', 1, 'MEDIA', '2026-04-16 09:30:00', '2026-04-16 14:00:00', 'PUBLICADO'),
(3, 14, 'Passeio Pedagógico ao Museu', 'Autorização necessária para visita guiada ao Museu Nacional.', 'IMAGEM', 'https://escola.edu.br', 1, 'ALTA', '2026-04-17 10:00:00', NULL, 'PENDENTE'),
(4, 15, 'Lista de Materiais de Laboratório', 'Trazer jaleco e caderno de anotações na próxima quarta-feira.', 'TEXTO', NULL, 0, 'BAIXA', '2026-04-18 11:00:00', '2026-04-18 11:05:00', 'PUBLICADO'),
(5, 13, 'Gincana Solidária sem Aprovação', 'Proposta de arrecadação externa sem validação da direção.', 'TEXTO', NULL, 1, 'MEDIA', '2026-04-19 13:00:00', NULL, 'RECUSADO');

-- 14. AVISO_SEGMENTACAO (5 registros)
INSERT INTO AVISO_SEGMENTACAO (id, aviso_id, tipo_alvo, alvo_id) VALUES
(1, 1, 'TODOS', NULL),
(2, 2, 'TURMA', 1),
(3, 3, 'TURMA', 2),
(4, 4, 'TURMA', 3),
(5, 5, 'PESSOA', 4);

-- 15. MENSAGEM (5 registros)
INSERT INTO MENSAGEM (id, remetente_id, destinatario_id, titulo, descricao, formato, url, tipo, data_criacao, status) VALUES
(1, 6, 13, 'Dúvida sobre lista de exercícios', 'Gostaria de confirmar a data de entrega da lista de Matemática.', 'TEXTO', NULL, 'DUVIDA', '2026-04-20 08:30:00', 'RESPONDIDO'),
(2, 7, 12, 'Justificativa de ausência', 'Minha filha terá consulta médica amanhã no horário da aula.', 'DOCUMENTO', 'https://escola.edu.br', 'OUTRO', '2026-04-20 09:15:00', 'RESPONDIDO'),
(3, 8, NULL, 'Sugestão para horário de saída', 'Sugiro organizar filas separadas por série na portaria.', 'TEXTO', NULL, 'SUGESTAO', '2026-04-20 10:40:00', 'AGUARDANDO DISTRIBUIÇÃO'),
(4, 9, 14, 'Elogio ao projeto de leitura', 'Parabéns pela dinâmica aplicada com os alunos do 9º ano.', 'TEXTO', NULL, 'ELOGIO', '2026-04-20 14:10:00', 'EM ANÁLISE'),
(5, 10, 11, 'Solicitação de declaração escolar', 'Preciso de declaração de matrícula atualizada para passe estudantil.', 'TEXTO', NULL, 'OUTRO', '2026-04-20 16:00:00', 'AGUARDANDO REDISTRIBUIÇÃO');

-- 16. RESPOSTA_MENSAGEM (5 registros)
INSERT INTO RESPOSTA_MENSAGEM (id, mensagem_id, titulo, descricao, data_criacao) VALUES
(1, 1, 'Re: Dúvida sobre lista de exercícios', 'Olá Sr. Carlos, a entrega foi prorrogada para sexta-feira.', '2026-04-20 11:00:00'),
(2, 2, 'Re: Justificativa de ausência', 'Recebido Sra. Ana Paula. A falta será abonada mediante apresentação do atestado.', '2026-04-20 11:45:00'),
(3, 4, 'Re: Elogio ao projeto de leitura', 'Muito obrigado pelo retorno! Ficamos felizes com o engajamento da turma.', '2026-04-20 15:30:00'),
(4, 1, 'Complemento: Gabarito disponível', 'O gabarito comentado será postado no mural após a aula.', '2026-04-20 16:10:00'),
(5, 2, 'Confirmação de registro na secretaria', 'Registro concluído no sistema acadêmico.', '2026-04-20 17:00:00');

-- 17. AUTORIZACAO_AVISO (5 registros)
INSERT INTO AUTORIZACAO_AVISO (id, aviso_id, avaliador_id, data_solicitacao, data_avaliacao, status, feedback) VALUES
(1, 2, 12, '2026-04-16 09:30:00', '2026-04-16 13:55:00', 'CONFIRMADA', 'Edital aprovado conforme calendário escolar.'),
(2, 3, 11, '2026-04-17 10:00:00', NULL, 'EM_ANALISE', 'Aguardando confirmação do transporte escolar.'),
(3, 5, 11, '2026-04-19 13:00:00', '2026-04-19 15:20:00', 'RECUSADA', 'Atividades externas dependem de aprovação prévia do conselho.'),
(4, 3, 12, '2026-04-17 10:05:00', '2026-04-17 11:00:00', 'CORRECAO', 'Favor anexar o termo de autorização dos pais.'),
(5, 2, 11, '2026-04-16 09:31:00', NULL, 'NAO_VISUALIZADA', NULL);

-- 18. ENVIO (5 registros)
INSERT INTO ENVIO (id, aviso_id, data_envio, canal, tipo_segmentacao) VALUES
(1, 1, '2026-04-15 08:05:00', 'MURAL_APP', 'TODOS'),
(2, 1, '2026-04-15 08:06:00', 'PUSH_NOTIFICATION', 'TODOS'),
(3, 2, '2026-04-16 14:00:00', 'MURAL_APP', 'TURMA'),
(4, 4, '2026-04-18 11:05:00', 'MURAL_APP', 'TURMA'),
(5, 4, '2026-04-18 11:06:00', 'EMAIL', 'TURMA');

-- 19. VISUALIZACAO (5 registros)
INSERT INTO VISUALIZACAO (aviso_id, pessoa_id, data_hora_visualizacao) VALUES
(1, 6, '2026-04-15 08:20:00'),
(1, 7, '2026-04-15 09:10:00'),
(1, 1, '2026-04-15 10:00:00'),
(2, 6, '2026-04-16 14:30:00'),
(4, 8, '2026-04-18 12:15:00');

-- 20. REACAO_AVISO (5 registros)
INSERT INTO REACAO_AVISO (aviso_id, pessoa_id, tipo) VALUES
(1, 6, 'IMPORTANTE'),
(1, 7, 'CURTIR'),
(2, 6, 'CURTIR'),
(2, 1, 'DUVIDA'),
(4, 8, 'CURTIR');

-- 21. COMENTARIO (5 registros)
INSERT INTO COMENTARIO (id, aviso_id, pessoa_id, texto, data_criacao) VALUES
(1, 1, 6, 'Presença confirmada!', '2026-04-15 08:25:00'),
(2, 1, 7, 'Haverá atendimento individual com os professores após a reunião?', '2026-04-15 09:15:00'),
(3, 1, 11, 'Sim, Sra. Ana Paula! Os docentes estarão disponíveis nas salas.', '2026-04-15 09:40:00'),
(4, 2, 1, 'Posso inscrever grupo com alunos de outra turma?', '2026-04-16 15:00:00'),
(5, 4, 8, 'Obrigado pelo lembrete, professora!', '2026-04-18 12:20:00');
