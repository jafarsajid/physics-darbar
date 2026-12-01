-- CSCA audit pass 2: foundation topics (M0/P0, weight 0) are not exam questions → out of the bank (engine practice stays);
-- MnO2/Cl2 electron-transfer counting is above CSCA level; fix "1y" formatting in PD.M3.1.t006.
update questions q set review_status = 'rejected'
from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
where q.topic_id = t.id and s.code in ('csca_math','csca_phy') and c.number = 0;
update qgen_items set active = false where id = 'C2.3.t001';
update questions set review_status = 'rejected' where source_note = 'engine:C2.3.t001';
update qgen_items set data = jsonb_set(data, '{constraints}', coalesce(data->'constraints','[]'::jsonb) || '["abs(q) != 1"]'::jsonb) where id = 'PD.M3.1.t006';
update questions set review_status = 'rejected' where source_note = 'engine:PD.M3.1.t006' and (body like '%x - 1y%' or body like '%x + 1y%' or body like '%x -1y%');
