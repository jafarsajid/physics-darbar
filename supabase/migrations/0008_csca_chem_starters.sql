-- A few starter CSCA Chemistry MCQs (AI-written, drafts awaiting mentor review)
create function pg_temp.add_mcq(
  p_subject text, p_chapter int, p_lang medium, p_standard q_standard, p_novelty q_novelty, p_diff int,
  p_body text, p_a text, p_b text, p_c text, p_d text, p_correct text, p_expl text
) returns void language plpgsql as $$
declare qid uuid; cid uuid;
begin
  select ch.id into cid from chapters ch join subjects s on s.id = ch.subject_id
   where s.code = p_subject and ch.number = p_chapter;
  insert into questions (chapter_id, format, body, options, lang, standard, novelty, difficulty, ai_generated, review_status)
  values (cid, 'mcq', p_body,
    jsonb_build_array(jsonb_build_object('key','a','text',p_a), jsonb_build_object('key','b','text',p_b),
                      jsonb_build_object('key','c','text',p_c), jsonb_build_object('key','d','text',p_d)),
    p_lang, p_standard, p_novelty, p_diff, true, 'draft')
  returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, jsonb_build_array(p_correct), p_expl);
end $$;

select pg_temp.add_mcq('csca_chem',1,'en','csca','standard',1,'What is the pH of a $0.01\,\text{mol/L}$ HCl solution?','$2$','$1$','$12$','$0.01$','a','HCl is a strong acid, so $[\text{H}^+] = 10^{-2}\,\text{mol/L}$ and $\text{pH} = -\log_{10}(10^{-2}) = 2$.');
select pg_temp.add_mcq('csca_chem',1,'en','csca','standard',1,'How many moles are in $36\,\text{g}$ of water ($M = 18\,\text{g/mol}$)?','$2\,\text{mol}$','$0.5\,\text{mol}$','$18\,\text{mol}$','$36\,\text{mol}$','a','$n = m/M = 36/18 = 2\,\text{mol}$.');
select pg_temp.add_mcq('csca_chem',2,'en','csca','standard',2,'Which of these is a redox reaction?','$\text{Zn} + \text{CuSO}_4 \rightarrow \text{ZnSO}_4 + \text{Cu}$','$\text{NaCl} + \text{AgNO}_3 \rightarrow \text{AgCl} + \text{NaNO}_3$','$\text{HCl} + \text{NaOH} \rightarrow \text{NaCl} + \text{H}_2\text{O}$','$\text{CaCO}_3 \rightarrow \text{CaO} + \text{CO}_2$','a','Zn goes from oxidation state $0$ to $+2$ (oxidised) and Cu from $+2$ to $0$ (reduced). The others keep every oxidation state unchanged.');
select pg_temp.add_mcq('csca_chem',3,'en','csca','standard',2,'For $\text{N}_2(g) + 3\text{H}_2(g) \rightleftharpoons 2\text{NH}_3(g)$, increasing the pressure shifts the equilibrium','to the right','to the left','nowhere','first left, then right','a','Le Chatelier: higher pressure favours the side with fewer gas moles — $2$ on the right versus $4$ on the left.');
select pg_temp.add_mcq('csca_chem',4,'en','csca','standard',1,'Which gas turns limewater milky?','$\text{CO}_2$','$\text{O}_2$','$\text{H}_2$','$\text{N}_2$','a','$\text{CO}_2 + \text{Ca(OH)}_2 \rightarrow \text{CaCO}_3\!\downarrow + \text{H}_2\text{O}$; the insoluble $\text{CaCO}_3$ makes it milky.');
