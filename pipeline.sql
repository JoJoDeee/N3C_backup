

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    L3C_full_cohort=Input(rid="ri.vector.main.execute.d0e94f9e-2fe3-4c5e-abed-11c5d1010938")
)
SELECT *
FROM L3C_full_cohort
where cvd_to_pasc > 28
and first_diagnosis_date > '2019-09-01' 

@transform_pandas(
    Output(rid="ri.vector.main.execute.d0e94f9e-2fe3-4c5e-abed-11c5d1010938"),
    PASC_Cases=Input(rid="ri.vector.main.execute.545c9bfb-4fd3-4a6b-acfa-0c5d8441e27f"),
    PASC_Ctrl=Input(rid="ri.vector.main.execute.45b0beae-ce13-4433-b3f9-443b04ef2e59")
)
select person_id ,pasc_lbl,pasc_start_date,first_diagnosis_date, datediff(pasc_start_date,first_diagnosis_date) cvd_to_pasc, data_partner_id, state, gender_1, race_1, ethnicity_1, age_at_covid, year_of_birth,'Dev' tset 
from PASC_Cases
where data_partner_id in (569,399,134,688,726,819,943,939 ,264,793,5,828,376,526,207,808,829,77,294,439, 770,213,198,406,813,507,966,901,23,157,10,908,260,336,325,353, 850,524,698,578,785,183,285,787,25,113,1003,170,243,478,200,266,135)
union 
select  person_id ,pasc_lbl,pasc_start_date,first_diagnosis_date, datediff(pasc_start_date,first_diagnosis_date) cvd_to_pasc, data_partner_id, state, gender_1, race_1, ethnicity_1, age_at_covid, year_of_birth,'ExternalVal' tset   from PASC_Cases
where data_partner_id in (75,960,25,605,181)
union
select person_id ,pasc_lbl,pasc_start_date,first_diagnosis_date, datediff(nvl(pasc_start_date,max_diag_date),first_diagnosis_date) cvd_to_pasc, data_partner_id, state, gender_1, race_1, ethnicity_1, age_at_covid, year_of_birth,'Dev' tset 
from PASC_Ctrl
where data_partner_id in (569,399,134,688,726,819,943,939 ,264,793,5,828,376,526,207,808,829,77,294,439, 770,213,198,406,813,507,966,901,23,157,10,908,260,336,325,353, 850,524,698,578,785,183,285,787,25,113,1003,170,243,478,200,266,135)
union 
select  person_id ,pasc_lbl,pasc_start_date,first_diagnosis_date, datediff(nvl(pasc_start_date,max_diag_date),first_diagnosis_date), data_partner_id, state, gender_1, race_1, ethnicity_1, age_at_covid, year_of_birth,'ExternalVal' tset   from PASC_Ctrl
where data_partner_id in (75,960,25,605,181)
;

/*
SELECT data_partner_id, state,  count(person_id) pcnt 
FROM PASC_Cases
where data_partner_id in --(75,960,25,605,181) 
(569,399,134,688,726,819,943	,939	,75,264	,793,5	,828,376	,526	,207	,808	,829	,77	,294	,439	,960, 770	,213	,198	,406	,813	,507	,966	,901	,23	,157	,10	,908 ,260	,336	,325	,353	, 850	,524	,698	,578	,785	,183	,285	,787	,25	,113	,1003,170	,243	,478	,605	,200	,266	,135,181)
group by data_partner_id, state
order by -data_partner_id,pcnt desc 

*/

---sites for external validation, 5 held out sites:
--- a data partner can collect patient data from multiple states but the majority always lays in 1 state for example 25 MA, 
/* 75 (1045 cases, and 37894 ctrls), ---- all null
 960	(500 cases, and 62091 ctrls),----- 960	MI	59088
 25	(107 cases, and 17,498 ctrls), ---25	MA	16,817
 605	(34 cases, and 25036 ctrls)  ,---605	FL	12692, 605	DE	6797, 605	PA	4368 ( may be mayo clinic ???)
 181	(2 cases, and 53965 ctrls)*/----181	VA	47644

/* Counts per cases ---after Hao updates they are the same data sources but larger numbers
569	2933 cases --- 193312 ctrls
399	2804 cases --- 244271 ctrls
134	2715
688	1970
726	1571
819	1124
943	1095
939	1094
75	1045
264	888
793	825
5	792
828	789
376	775
526	743
207	667
808	608
829	590
77	557
294	551
439	550
960	500
770	467
213	466
198	421
406	413
813	393
507	376
966	342
----------null	331
901	313
23	307
157	274
10	274
908	266
260	262
336	252
325	202
353	200
850	195
524	191
698	159
578	156
785	148
183	144
285	144
787	135
25	107
113	87
1003	66
170	58
243	57
478	44
605	34
200	33
266	29
135	13
181	2*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.36a1e7d3-a156-4b95-8890-fc9259031682"),
    LR_Data_p1=Input(rid="ri.foundry.main.dataset.a8b43610-4e0c-44fc-9bec-02c189b050aa"),
    LR_Data_p2=Input(rid="ri.foundry.main.dataset.dca2ca52-0cab-46c8-8247-81aafea460f6"),
    LR_demo_pervisit=Input(rid="ri.foundry.main.dataset.b30369e2-4fa9-45fa-b91c-b8640a4b64bf")
)
SELECT *
FROM LR_Data_p1
union 
SELECT *
FROM LR_demo_pervisit
union
SELECT *
FROM LR_Data_p2

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.a8b43610-4e0c-44fc-9bec-02c189b050aa"),
    LR_Med=Input(rid="ri.foundry.main.dataset.666d15ca-cbfc-4168-a5c0-99820f854a0b"),
    LR_NLP=Input(rid="ri.foundry.main.dataset.a9dcd144-e75a-4096-960f-5e0dfea529d0"),
    LR_Proc=Input(rid="ri.foundry.main.dataset.93073889-1614-4ff4-8685-a9e7acf72b4a"),
    LR_cond=Input(rid="ri.foundry.main.dataset.20db8a95-45d4-4cc9-8c6d-b5ec254e03e6")
)
SELECT person_id, concat('M_',cast(drug_concept_id as string)) event_cid, nvl(event_start, event_end) event_date
FROM LR_Med
union 
SELECT person_id, concat('D_',cast(condition_concept_id as string)) event_cid, nvl(event_start, event_end) event_date
FROM LR_cond
where condition_concept_id>0
union --- may need to remove it 
SELECT person_id, concat('D_',cast(condition_source_concept_id as string)) event_cid, nvl(event_start, event_end) event_date
FROM LR_cond
where condition_source_concept_id>0
union 
SELECT person_id, concat('P_',cast(procedure_concept_id as string)) event_cid, nvl(min(event_start), max(event_end)) event_date
FROM LR_Proc
where procedure_concept_id>0
group by person_id, procedure_concept_id
union 
SELECT person_id, concat('N_',cast(note_nlp_concept_id as string)) event_cid, nvl(min(event_start), max(event_end)) event_date
FROM LR_NLP
where note_nlp_concept_id>0
group by person_id, note_nlp_concept_id

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.dca2ca52-0cab-46c8-8247-81aafea460f6"),
    LR_obs=Input(rid="ri.foundry.main.dataset.59884e01-0c97-41a1-b80b-61a2f385874a")
)
SELECT person_id, concat('O_',cast(observation_concept_id as string),'_',cast(qualifier_concept_id as string),'_',cast(value_concept_id as string)) event_cid, nvl(event_start, event_end) event_date
FROM LR_obs
group by person_id, concat('O_',cast(observation_concept_id as string),'_',cast(qualifier_concept_id as string),'_',cast(value_concept_id as string)), nvl(event_start, event_end)

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.659b8f38-8d2d-49aa-a9eb-f8876da90fc0"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    LR_Measure=Input(rid="ri.foundry.main.dataset.6ec68a02-3efd-4920-8b84-28ecec2a9258")
)
select x.* 
from L3C_full_Cohort_Cl1 y 
inner join LR_Measure x 
on y.person_id=x.person_id 
where nvl(x.measurement_date, date(measurement_datetime)) < y.first_diagnosis_date +28 and visit_occurrence_id>'0' 

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.6ec68a02-3efd-4920-8b84-28ecec2a9258"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    measurement=Input(rid="ri.foundry.main.dataset.29834e2c-f924-45e8-90af-246d29456293")
)
SELECT *
FROM measurement
where person_id in (select person_id from L3C_full_Cohort_Cl1)
and measurement_concept_id>0

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.45e34b10-25ca-4f8b-978e-fcc64619deca"),
    LR_Meas=Input(rid="ri.foundry.main.dataset.659b8f38-8d2d-49aa-a9eb-f8876da90fc0")
)
SELECT measurement_concept_id, measurement_concept_name,
nvl(value_as_concept_id,0) nvalue_as_concept_id, max(value_as_concept_name) value_concept_name , count(distinct person_id) pcnt, count(distinct visit_occurrence_id) vcnt, count (*)cins
FROM LR_Meas
where measurement_concept_name is not null
group by measurement_concept_id, measurement_concept_name, nvl(value_as_concept_id,0) 
order by pcnt desc,measurement_concept_id desc
---97,665 rows with or without name
/*SELECT measurement_concept_id, measurement_concept_name,
value_as_concept_id, value_as_concept_name, count(distinct person_id) pcnt, count(distinct visit_occurrence_id) vcnt, count (*)cins
FROM LR_Meas
where measurement_concept_name is not null
group by measurement_concept_id, measurement_concept_name,
value_as_concept_id, value_as_concept_name
order by pcnt desc,measurement_concept_id desc*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.666d15ca-cbfc-4168-a5c0-99820f854a0b"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    drug_exposure=Input(rid="ri.foundry.main.dataset.fd499c1d-4b37-4cda-b94f-b7bf70a014da"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
SELECT a.person_id, drug_concept_id, drug_source_concept_id, drug_type_concept_name, nvl(min(visit_start_date), min(drug_exposure_start_date)) event_start,  nvl(max(visit_end_date), max(drug_exposure_end_date)) event_end
FROM (select x.* from L3C_full_Cohort_Cl1 y inner join drug_exposure x on y.person_id=x.person_id where nvl(x.drug_exposure_start_date,drug_exposure_end_date)< y.first_diagnosis_date+28) a
left join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
where drug_concept_id>0
group by a.person_id, a.visit_occurrence_id, drug_concept_id, drug_source_concept_id, drug_type_concept_name
/* need to add to the group by the drug exposure start date for records with null visit_occurrence*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.a9dcd144-e75a-4096-960f-5e0dfea529d0"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    note=Input(rid="ri.foundry.main.dataset.486a4645-fb30-4ffb-b1a9-8218e9309532"),
    note_nlp=Input(rid="ri.foundry.main.dataset.a8825cdf-4429-4bf7-91fd-013994737c20"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
SELECT a.new_person_id person_id, a.note_nlp_concept_id, nvl(min(visit_start_date), min(new_note_date)) event_start,  nvl(max(visit_end_date), max(new_note_date)) event_end
FROM (select y.person_id new_person_id,z.visit_occurrence_id new_visit_occurrence_id, x.note_nlp_concept_id, nvl(z.note_date, date(z.note_datetime)) new_note_date from L3C_full_Cohort_Cl1 y inner join note z on y.person_id=z.person_id inner join note_nlp x on z.note_id=x.note_id where nvl(z.note_date, date(z.note_datetime))< y.first_diagnosis_date+28) a
left join visit_occurrence b
on a.new_visit_occurrence_id=b.visit_occurrence_id
group by a.new_person_id, a.new_visit_occurrence_id, a.note_nlp_concept_id

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.93073889-1614-4ff4-8685-a9e7acf72b4a"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    procedure_occurrence=Input(rid="ri.foundry.main.dataset.f8826e21-741d-49bb-a7eb-47ea98bb2b5f"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
SELECT a.person_id, procedure_concept_id, procedure_source_concept_id, ---procedure_type_concept_name,
 nvl(min(visit_start_date), min(procedure_date)) event_start,  nvl(max(visit_end_date), max(procedure_date)) event_end
FROM  (select x.* from L3C_full_Cohort_Cl1 y inner join procedure_occurrence x on y.person_id=x.person_id where procedure_date < y.first_diagnosis_date +28)a
left join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
group by a.person_id, a.visit_occurrence_id, a.procedure_concept_id, a.procedure_source_concept_id ---, a.procedure_type_concept_name
/* need to add to the group by the condition start date for records with null visit_occurrence*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.3d445cd3-5fb9-4e3b-9130-59f9ae165d8a"),
    LR_Data=Input(rid="ri.foundry.main.dataset.36a1e7d3-a156-4b95-8890-fc9259031682")
)
SELECT event_cid, row_number() over(order by (event_cid) ) token_id ---later will create using Row_number() over(order by random()) and fix it ;)
FROM LR_Data
group by event_cid

----should clean using QC_token, but will do later and compare results, also need to clean the NLP table --- but now testing

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.20db8a95-45d4-4cc9-8c6d-b5ec254e03e6"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    condition_occurrence=Input(rid="ri.foundry.main.dataset.526c0452-7c18-46b6-8a5d-59be0b79a10b"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)

SELECT a.person_id, condition_concept_id, condition_source_concept_id, condition_type_concept_name, nvl(min(visit_start_date), min(condition_start_date)) event_start,  nvl(max(visit_end_date), max(condition_end_date)) event_end
FROM (select x.* from L3C_full_Cohort_Cl1 y inner join condition_occurrence x on y.person_id=x.person_id where nvl(x.condition_start_date,condition_end_date)< y.first_diagnosis_date +28)a
left join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
group by a.person_id, a.visit_occurrence_id, a.condition_concept_id, a.condition_source_concept_id, a.condition_type_concept_name
/* need to add to the group by the condition start date for records with null visit_occurrence*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.b1675c85-e8ea-44aa-ad20-4f8e020e1a87"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    Lr_data_visit_list=Input(rid="ri.vector.main.execute.f1b46593-8133-4be8-807f-4b204e58a242")
)
SELECT  distinct a.person_id, array(b.pasc_lbl, nvl(b.cvd_to_pasc,1000) ) label ,collect_list (vis_list) over w vis_lol 
FROM Lr_data_visit_list a
inner join (select person_id, pasc_lbl , cvd_to_pasc from L3C_full_Cohort_Cl1 where cvd_to_pasc>28 and tset='Dev') b on a.person_id=b.person_id
Window w as (partition by a.person_id order by event_date rows between unbounded preceding and unbounded following)
/*SELECT  person_id, collect_list (token_list) over (partition by person_id order by (event_date)) tok_lol, collect_list(daystonext) over (partition by person_id order by (event_date)) dtn_list
*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.14466dc5-bd18-4cb7-ba23-f2a319451bdc"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    LR_Data=Input(rid="ri.foundry.main.dataset.36a1e7d3-a156-4b95-8890-fc9259031682"),
    LR_Token_Dict=Input(rid="ri.foundry.main.dataset.3d445cd3-5fb9-4e3b-9130-59f9ae165d8a")
)
select distinct x.person_id, z.pasc_lbl, nvl(z.cvd_to_pasc,1000) tte, collect_list(token_id) over w tok_list
from
(SELECT a.person_id, b.token_id, min(a.event_date) min_ev_dt
FROM LR_Data a inner join LR_Token_Dict b
on a.event_cid=b.event_cid
group by a.person_id, b.token_id) x 
inner join (select person_id, pasc_lbl , cvd_to_pasc from L3C_full_Cohort_Cl1 where cvd_to_pasc>28 and tset='Dev') z on x.person_id=z.person_id
Window w as (partition by x.person_id order by  min_ev_dt rows between unbounded preceding and unbounded following)

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.2833c21b-3312-4a6a-933e-220ac6990dba"),
    LR_Data=Input(rid="ri.foundry.main.dataset.36a1e7d3-a156-4b95-8890-fc9259031682"),
    Token_dict_boQC=Input(rid="ri.foundry.main.dataset.0ac32c1c-c3eb-4ea5-b8b0-46fddb6f4711")
)
select distinct x.*, nvl(datediff(lead ( event_date) over( partition by person_id order by event_date ),event_date),0) daystonext
from
(SELECT distinct a.person_id, collect_list(b.token_id) over (partition by person_id,event_date order by event_date) token_list, a.event_date 
FROM LR_Data a inner join Token_dict_boQC b
on a.event_cid=b.event_cid) x 

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.68e4b901-9c3c-4950-b785-531a42288f56"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    person=Input(rid="ri.foundry.main.dataset.af5e5e91-6eeb-4b14-86df-18d84a5aa010")
)
SELECT person_id, nvl(year_of_birth, 1920) yob, data_partner_id, gender_concept_name, race_concept_name, ethnicity_concept_name
FROM person
where person_id in (select person_id from L3C_full_Cohort_Cl1)
group by person_id, year_of_birth , data_partner_id, gender_concept_name, race_concept_name, ethnicity_concept_name

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.b30369e2-4fa9-45fa-b91c-b8640a4b64bf"),
    LR_demo=Input(rid="ri.foundry.main.dataset.68e4b901-9c3c-4950-b785-531a42288f56"),
    person_events=Input(rid="ri.vector.main.execute.cbee316e-dbee-48cf-a99e-51f0ca3b99f7")
)
-- SELECT a.person_id, concat('g_',b.gender_concept_name) event_cid, a.event_date
-- FROM person_events a inner join Lr_demo_cleaned b on a.person_id=b.person_id
-- union 
-- SELECT a.person_id, concat('r_',b.race_concept_name) event_cid, a.event_date
-- FROM person_events a inner join Lr_demo_cleaned b on a.person_id=b.person_id
-- union 
-- SELECT a.person_id, concat('e_',b.ethnicity_concept_name) event_cid, a.event_date
-- FROM person_events a inner join Lr_demo_cleaned b on a.person_id=b.person_id
-- union
-- SELECT a.person_id, concat('a_',cast(( year(event_date)-yob  ) as string) )event_cid, a.event_date
-- FROM person_events a inner join Lr_demo_cleaned b on a.person_id=b.person_id

SELECT a.person_id, concat('g_',b.gender_concept_name) event_cid, a.event_date
FROM person_events a inner join LR_demo b on a.person_id=b.person_id
union 
SELECT a.person_id, concat('r_',b.race_concept_name) event_cid, a.event_date
FROM person_events a inner join LR_demo b on a.person_id=b.person_id
union 
SELECT a.person_id, concat('e_',b.ethnicity_concept_name) event_cid, a.event_date
FROM person_events a inner join LR_demo b on a.person_id=b.person_id
union
SELECT a.person_id, concat('a_',cast(( year(event_date)-yob  ) as string) )event_cid, a.event_date
FROM person_events a inner join LR_demo b on a.person_id=b.person_id

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.59884e01-0c97-41a1-b80b-61a2f385874a"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    LR_observ=Input(rid="ri.foundry.main.dataset.43283789-2886-4188-9471-acdedb031b31"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
/*SELECT *
FROM LR_observ a
inner join visit_occurrence b on a.person_id=b.person_id and a.visit_occurrence_id=b.visit_occurrence_id
where observation_concept_id>0 
*/
SELECT a.person_id, a.observation_concept_id, nvl(a.value_as_concept_id,0) value_concept_id, nvl(a.qualifier_concept_id ,0) qualifier_concept_id,
 nvl(min(visit_start_date), min(nvl(observation_date, date(observation_datetime))) ) event_start,  nvl(max(visit_end_date), max(nvl(observation_date, date(observation_datetime)))) event_end
FROM  (select x.* from L3C_full_Cohort_Cl1 y inner join LR_observ x on y.person_id=x.person_id where nvl(observation_date, date(observation_datetime)) < y.first_diagnosis_date +28 and observation_concept_id>0 and visit_occurrence_id>'0' )a
inner join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
group by a.person_id, a.observation_concept_id, nvl(a.value_as_concept_id,0) , nvl(a.qualifier_concept_id ,0) ,a.visit_occurrence_id

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.43283789-2886-4188-9471-acdedb031b31"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    observation=Input(rid="ri.foundry.main.dataset.6ed38f3b-3fc9-4131-89d9-e443bb8c54fc"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
select * from  observation 
where person_id in (select person_id from L3C_full_Cohort_Cl1)
--and observation_concept_id>0 
--and visit_occurrence_id>0 

/*SELECT a.person_id, a.observation_concept_id, nvl(a.value_as_concept_id,0) value_concept_id, nvl(a.qualifier_concept_id ,0) qualifier_concept_id,
 nvl(min(visit_start_date), min(nvl(observation_date, date(observation_datetime))) ) event_start,  nvl(max(visit_end_date), max(nvl(observation_date, date(observation_datetime)))) event_end
FROM  (select x.* from L3C_full_Cohort_Cl1 y inner join observation x on y.person_id=x.person_id where nvl(observation_date, date(observation_datetime)) < y.first_diagnosis_date +28 and observation_concept_id>0 and visit_occurrence_id>0 )a
left join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
group by a.person_id, a.observation_concept_id, nvl(a.value_as_concept_id,0) , nvl(a.qualifier_concept_id ,0) ,a.visit_occurrence_id
*/

/*

select * from
(SELECT a.observation_concept_id, a.value_as_concept_id, a.qualifier_concept_id, a.observation_concept_name, a.value_as_concept_name, a.qualifier_concept_name
FROM observation a group by a.observation_concept_id, a.value_as_concept_id, a.qualifier_concept_id, a.observation_concept_name, a.value_as_concept_name, a.qualifier_concept_name)x
inner join concept b
on x.observation_concept_id=b.concept_id
--inner join concept c
--on a.observation_source_concept_id=c.concept_id
--inner join concept d
--on a.value_as_concept_id=c.concept_class_id
*/

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.dcadc015-05ed-41fe-a0c9-e22218e4be1f"),
    L3C_full_Cohort_Cl1=Input(rid="ri.foundry.main.dataset.d33cec4b-0c96-4a10-892d-377734140464"),
    LR_Data=Input(rid="ri.foundry.main.dataset.36a1e7d3-a156-4b95-8890-fc9259031682"),
    Token_dict_boQC=Input(rid="ri.foundry.main.dataset.0ac32c1c-c3eb-4ea5-b8b0-46fddb6f4711")
)
select distinct x.person_id, z.pasc_lbl, nvl(z.cvd_to_pasc,1000) tte, collect_list(token_id) over w tok_list
from
(SELECT a.person_id, b.token_id, min(a.event_date) min_ev_dt
FROM LR_Data a inner join Token_dict_boQC b
on a.event_cid=b.event_cid
group by a.person_id, b.token_id) x 
inner join (select person_id, pasc_lbl , cvd_to_pasc from L3C_full_Cohort_Cl1 where cvd_to_pasc>28 and tset='Dev') z on x.person_id=z.person_id
Window w as (partition by x.person_id order by  min_ev_dt rows between unbounded preceding and unbounded following)

@transform_pandas(
    Output(rid="ri.vector.main.execute.f1b46593-8133-4be8-807f-4b204e58a242"),
    LR_data_token_pervisit_list=Input(rid="ri.foundry.main.dataset.2833c21b-3312-4a6a-933e-220ac6990dba")
)
SELECT person_id, event_date, array(array(daystonext),token_list) vis_list
FROM LR_data_token_pervisit_list

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.bb3c3d46-251f-4fde-b138-76bf9b8300e5"),
    LR_Meas=Input(rid="ri.foundry.main.dataset.659b8f38-8d2d-49aa-a9eb-f8876da90fc0"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
SELECT a.person_id, a.measurement_concept_id, 
 nvl(min(visit_start_date), min(nvl(measurement_date, date(measurement_datetime))) ) event_start,  nvl(max(visit_end_date), max(nvl(measurement_date, date(measurement_datetime)))) event_end
FROM  LR_Meas a
inner join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
where measurement_concept_name is not null
group by a.person_id, a.measurement_concept_id,a.visit_occurrence_id

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.7ffac49e-e221-4a1a-a06e-4523c578befb"),
    LR_Meas=Input(rid="ri.foundry.main.dataset.659b8f38-8d2d-49aa-a9eb-f8876da90fc0")
)
SELECT *
FROM LR_Meas
where value_as_number is not null
and range_high is not null
and range_low is not null

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.9f439ba5-4fef-4e59-876d-cd1bec3ed03e"),
    Lr_labs_numeric=Input(rid="ri.foundry.main.dataset.7ffac49e-e221-4a1a-a06e-4523c578befb"),
    visit_occurrence=Input(rid="ri.foundry.main.dataset.3f74d43a-d981-4e17-93f0-21c811c57aab")
)
/*SELECT person_id, measurement_concept_id, measurement_concept_name, visit_occurrence_id, value_as_number, range_low, range_high,
(case when (value_as_number>= range_low and  value_as_number<= range_high) then 'Normal' when value_as_number > range_high then 'High'  when value_as_number < range_low then 'low' else 'Check' end) cat_result, concat('L_',cast(measurement_concept_id as string),'_', (case when (value_as_number>= range_low and  value_as_number<= range_high) then 'Normal' when value_as_number > range_high then 'High'  when value_as_number < range_low then 'low' else 'Check' end)) event
*/
SELECT a.person_id, concat('L_',cast(measurement_concept_id as string),'_', (case when (max(value_as_number)>= max(range_low) and  max(value_as_number)<= max(range_high)) then 'Normal' when max(value_as_number) > max(range_high) then 'High'  when max(value_as_number) < max(range_low) then 'low' else 'Check' end)) event, 
 nvl(min(visit_start_date), min(nvl(measurement_date, date(measurement_datetime))) ) event_start,  nvl(max(visit_end_date), max(nvl(measurement_date, date(measurement_datetime)))) event_end
FROM  Lr_labs_numeric a
inner join visit_occurrence b
on a.visit_occurrence_id=b.visit_occurrence_id
where measurement_concept_name is not null
group by a.person_id, a.measurement_concept_id,a.visit_occurrence_id

@transform_pandas(
    Output(rid="ri.vector.main.execute.545c9bfb-4fd3-4a6b-acfa-0c5d8441e27f"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.61837675-d14e-4324-886b-6b489789bf96")
)
SELECT *
FROM Pts1_cl_summary_hy
where pasc_lbl=1
and pasc_start_date> first_diagnosis_date

@transform_pandas(
    Output(rid="ri.vector.main.execute.45b0beae-ce13-4433-b3f9-443b04ef2e59"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.61837675-d14e-4324-886b-6b489789bf96")
)
SELECT *
FROM Pts1_cl_summary_hy a
where pasc_lbl=0
and a.Long_COVID_clinic_visit_post_covid_indicator=0 ---- =1: 2191 rows, will drop from my controls, will not add to cases now
and (a.PEPTICULCER_post_covid_indicator=0 or (a.PEPTICULCER_post_covid_indicator=1 and a.PEPTICULCER_before_or_day_of_covid_indicator=1))----- PU after COVID but not before 16753, and PU before and after 25095, exclude those
and (a.MILDLIVERDISEASE_post_covid_indicator=0 or (a.MILDLIVERDISEASE_post_covid_indicator=1 and a.MILDLIVERDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.MODERATESEVERELIVERDISEASE_post_covid_indicator=0 or (a.MODERATESEVERELIVERDISEASE_post_covid_indicator=1 and a.MODERATESEVERELIVERDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.THALASSEMIA_post_covid_indicator=0 or (a.THALASSEMIA_post_covid_indicator=1 and a.THALASSEMIA_before_or_day_of_covid_indicator=1)) 
and (a.RHEUMATOLOGICDISEASE_post_covid_indicator=0 or (a.RHEUMATOLOGICDISEASE_post_covid_indicator=1 and a.RHEUMATOLOGICDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.DEMENTIA_post_covid_indicator=0 or (a.DEMENTIA_post_covid_indicator=1 and a.DEMENTIA_before_or_day_of_covid_indicator=1)) 
and (a.CONGESTIVEHEARTFAILURE_post_covid_indicator=0 or (a.CONGESTIVEHEARTFAILURE_post_covid_indicator=1 and a.CONGESTIVEHEARTFAILURE_before_or_day_of_covid_indicator=1)) 
and (a.KIDNEYDISEASE_post_covid_indicator=0 or (a.KIDNEYDISEASE_post_covid_indicator=1 and a.KIDNEYDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.DIABETESCOMPLICATED_post_covid_indicator=0 or (a.DIABETESCOMPLICATED_post_covid_indicator=1 and a.DIABETESCOMPLICATED_before_or_day_of_covid_indicator=1)) 
and (a.CEREBROVASCULARDISEASE_post_covid_indicator=0 or (a.CEREBROVASCULARDISEASE_post_covid_indicator=1 and a.CEREBROVASCULARDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.PERIPHERALVASCULARDISEASE_post_covid_indicator=0 or (a.PERIPHERALVASCULARDISEASE_post_covid_indicator=1 and a.PERIPHERALVASCULARDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.HEARTFAILURE_post_covid_indicator=0 or (a.HEARTFAILURE_post_covid_indicator=1 and a.HEARTFAILURE_before_or_day_of_covid_indicator=1)) 
and (a.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator=0 or (a.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator=1 and a.HEMIPLEGIAORPARAPLEGIA_before_or_day_of_covid_indicator=1)) 
and (a.PSYCHOSIS_post_covid_indicator=0 or (a.PSYCHOSIS_post_covid_indicator=1 and a.PSYCHOSIS_before_or_day_of_covid_indicator=1)) 
and (a.CORONARYARTERYDISEASE_post_covid_indicator=0 or (a.CORONARYARTERYDISEASE_post_covid_indicator=1 and a.CORONARYARTERYDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.DEPRESSION_post_covid_indicator=0 or (a.DEPRESSION_post_covid_indicator=1 and a.DEPRESSION_before_or_day_of_covid_indicator=1)) 
and (a.CHRONICLUNGDISEASE_post_covid_indicator=0 or (a.CHRONICLUNGDISEASE_post_covid_indicator=1 and a.CHRONICLUNGDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.SICKLECELLDISEASE_post_covid_indicator=0 or (a.SICKLECELLDISEASE_post_covid_indicator=1 and a.SICKLECELLDISEASE_before_or_day_of_covid_indicator=1)) 
and (a.MYOCARDIALINFARCTION_post_covid_indicator=0 or (a.MYOCARDIALINFARCTION_post_covid_indicator=1 and a.MYOCARDIALINFARCTION_before_or_day_of_covid_indicator=1)) 
and (a.DIABETESUNCOMPLICATED_post_covid_indicator=0 or (a.DIABETESUNCOMPLICATED_post_covid_indicator=1 and a.DIABETESUNCOMPLICATED_before_or_day_of_covid_indicator=1)) 
and (a.CARDIOMYOPATHIES_post_covid_indicator=0 or (a.CARDIOMYOPATHIES_post_covid_indicator=1 and a.CARDIOMYOPATHIES_before_or_day_of_covid_indicator=1)) 
and (a.HYPERTENSION_post_covid_indicator=0 or (a.HYPERTENSION_post_covid_indicator=1 and a.HYPERTENSION_before_or_day_of_covid_indicator=1)) 
and (a.OTHERIMMUNOCOMPROMISED_post_covid_indicator=0 or (a.OTHERIMMUNOCOMPROMISED_post_covid_indicator=1 and a.OTHERIMMUNOCOMPROMISED_before_or_day_of_covid_indicator=1)) 
and (a.PULMONARYEMBOLISM_post_covid_indicator=0 or (a.PULMONARYEMBOLISM_post_covid_indicator=1 and a.PULMONARYEMBOLISM_before_or_day_of_covid_indicator=1)) 

-------------------5,491,245 ctrls

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.85c494da-15fd-4e67-b63c-439dc684d65b"),
    LR_Measure_QC=Input(rid="ri.foundry.main.dataset.45e34b10-25ca-4f8b-978e-fcc64619deca")
)
SELECT value_concept_name, count(distinct nvalue_as_concept_id) idcnt, count(distinct measurement_concept_id) cid, sum(pcnt) ptotal
FROM LR_Measure_QC
where value_concept_name > '999999'
and pcnt>250 ---->100 551, >200 433
group by value_concept_name
order by cid desc, ptotal desc,value_concept_name

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.67819035-45f5-4be0-b10f-64404d88e22d"),
    LR_Data_p1=Input(rid="ri.foundry.main.dataset.a8b43610-4e0c-44fc-9bec-02c189b050aa"),
    LR_Data_p2=Input(rid="ri.foundry.main.dataset.dca2ca52-0cab-46c8-8247-81aafea460f6"),
    LR_demo_pervisit=Input(rid="ri.foundry.main.dataset.b30369e2-4fa9-45fa-b91c-b8640a4b64bf"),
    concept=Input(rid="ri.foundry.main.dataset.5cb3c4a3-327a-47bf-a8bf-daf0cafe6772")
)
select a.*  from
(SELECT event_cid, count(distinct person_id) pcnt, count(*) cins 
FROM LR_Data_p1
group by event_cid) a
inner join concept b on  substring(a.event_cid,3) = b.concept_id ---inner join mostly NLP have no identified concepts, I need to clean the NLP table as well
union
select a.* from
(SELECT event_cid, count(distinct person_id) pcnt, count(*) cins 
FROM LR_Data_p2
group by event_cid) a
inner join concept b on  split(a.event_cid,'_')[1] = b.concept_id
where b.concept_class_id != 'Context-dependent'
union
SELECT event_cid, count(distinct person_id) pcnt, count(*) cins 
FROM LR_demo_pervisit
where event_cid not like 'a_-%'
group by event_cid

@transform_pandas(
    Output(rid="ri.vector.main.execute.4ff42040-a0f4-4094-ac6f-e470a4e0d88e"),
    L3C_full_cohort=Input(rid="ri.vector.main.execute.d0e94f9e-2fe3-4c5e-abed-11c5d1010938")
)
SELECT count(*)
FROM L3C_full_cohort
where --pasc_lbl=1 and 
cvd_to_pasc > 28 ---<28 is 10096, so cases 26508
---and pasc_start_date >'2020-01-01' ---26508
and first_diagnosis_date > '2019-07-01' --- 1,794,726 patients including 26,501 cases

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.0ac32c1c-c3eb-4ea5-b8b0-46fddb6f4711"),
    QC_tokens=Input(rid="ri.foundry.main.dataset.67819035-45f5-4be0-b10f-64404d88e22d")
)
SELECT event_cid,pcnt,cins, row_number() over(order by (pcnt,cins,event_cid) desc) token_id --- this version token_id reflect the token freq
FROM QC_tokens
group by event_cid,pcnt,cins

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.99f60f1e-5acb-4dd5-a8e7-430824a685df"),
    QC_tokens=Input(rid="ri.foundry.main.dataset.67819035-45f5-4be0-b10f-64404d88e22d")
)
SELECT
  event_cid,
  CASE
    WHEN pcnt < 21 THEN 21
    ELSE pcnt
  END AS pcnt,
  cins,
  ROW_NUMBER() OVER (
    ORDER BY
      CASE WHEN pcnt < 21 THEN 21 ELSE pcnt END DESC,
      cins DESC,
      event_cid DESC
  ) AS token_id
FROM QC_tokens
GROUP BY event_cid, pcnt, cins;

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.8ec64ede-04fe-4468-8d66-2e3a5a69634f"),
    LR_demo=Input(rid="ri.foundry.main.dataset.68e4b901-9c3c-4950-b785-531a42288f56"),
    dev_data_rand_split=Input(rid="ri.foundry.main.dataset.f44a39fd-75e1-4937-8061-6ca83c9771a4")
)
SELECT 
  d.person_id, 
  d.lbl, 
  l.gender_concept_name, 
  l.race_concept_name, 
  l.ethnicity_concept_name,
  2025 - l.yob AS age
FROM dev_data_rand_split AS d
LEFT JOIN LR_demo AS l
  ON d.person_id = l.person_id;

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.b62dbfc6-912e-4879-853d-3905740821f4"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.61837675-d14e-4324-886b-6b489789bf96"),
    cohort_sumamry=Input(rid="ri.foundry.main.dataset.8ec64ede-04fe-4468-8d66-2e3a5a69634f")
)
SELECT c.*, p.DEMENTIA_before_or_day_of_covid_indicator,p.DEMENTIA_post_covid_indicator, p.CARDIOMYOPATHIES_before_or_day_of_covid_indicator,p.CARDIOMYOPATHIES_post_covid_indicator, p.CEREBROVASCULARDISEASE_before_or_day_of_covid_indicator, p.CEREBROVASCULARDISEASE_post_covid_indicator, p.CORONARYARTERYDISEASE_before_or_day_of_covid_indicator, p.CORONARYARTERYDISEASE_post_covid_indicator, p.DEPRESSION_before_or_day_of_covid_indicator, p.DEPRESSION_post_covid_indicator, p.DIABETESCOMPLICATED_before_or_day_of_covid_indicator, p.DIABETESCOMPLICATED_post_covid_indicator, p.HEARTFAILURE_before_or_day_of_covid_indicator,p.HEARTFAILURE_post_covid_indicator, p.HEMIPLEGIAORPARAPLEGIA_before_or_day_of_covid_indicator, p.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator, p.MYOCARDIALINFARCTION_before_or_day_of_covid_indicator, p.MYOCARDIALINFARCTION_post_covid_indicator, p.PSYCHOSIS_before_or_day_of_covid_indicator, p.PSYCHOSIS_post_covid_indicator,p.SUBSTANCEABUSE_before_or_day_of_covid_indicator, p.SUBSTANCEABUSE_post_covid_indicator, p.number_of_COVID_vaccine_doses_before_or_day_of_covid, p.number_of_COVID_vaccine_doses_post_covid
FROM cohort_sumamry as c
LEFT JOIN Pts1_cl_summary_hy as p
ON c.person_id = p.person_id

@transform_pandas(
    Output(rid="ri.vector.main.execute.5649f30e-a63d-439b-80d0-3727846059ed"),
    LR_Token_Dict=Input(rid="ri.foundry.main.dataset.3d445cd3-5fb9-4e3b-9130-59f9ae165d8a")
)
SELECT max(token_id)
FROM LR_Token_Dict

@transform_pandas(
    Output(rid="ri.vector.main.execute.cbee316e-dbee-48cf-a99e-51f0ca3b99f7"),
    LR_Data_p1=Input(rid="ri.foundry.main.dataset.a8b43610-4e0c-44fc-9bec-02c189b050aa")
)
SELECT person_id, event_date
FROM LR_Data_p1
group by person_id, event_date

@transform_pandas(
    Output(rid="ri.vector.main.execute.d899778f-527c-45ef-a8fc-64bc2bfd758b"),
    Token_dict_boQC=Input(rid="ri.foundry.main.dataset.0ac32c1c-c3eb-4ea5-b8b0-46fddb6f4711")
)
SELECT min(token_id)
FROM Token_dict_boQC
where pcnt<500 ---- 20 77k,100 46k, 500 24k, 1000 17K

@transform_pandas(
    Output(rid="ri.vector.main.execute.3cd98714-ee67-4688-a055-eff9b00380ee"),
    concept=Input(rid="ri.foundry.main.dataset.5cb3c4a3-327a-47bf-a8bf-daf0cafe6772")
)
SELECT *
FROM concept
where concept_id = 35207173

@transform_pandas(
    Output(rid="ri.vector.main.execute.4803145a-e140-4fe9-b689-fa693d386134"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.61837675-d14e-4324-886b-6b489789bf96"),
    cohort_sumamry=Input(rid="ri.foundry.main.dataset.8ec64ede-04fe-4468-8d66-2e3a5a69634f")
)
SELECT
  COUNT(*) AS total_patients,

  -- Dementia
  SUM(
    CASE
      WHEN p.DEMENTIA_before_or_day_of_covid_indicator = 1
        OR p.DEMENTIA_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS dementia_occurrence,

  -- Cardiomyopathies
  SUM(
    CASE
      WHEN p.CARDIOMYOPATHIES_before_or_day_of_covid_indicator = 1
        OR p.CARDIOMYOPATHIES_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS cardiomyopathies_occurrence,

  -- Cerebrovascular disease
  SUM(
    CASE
      WHEN p.CEREBROVASCULARDISEASE_before_or_day_of_covid_indicator = 1
        OR p.CEREBROVASCULARDISEASE_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS cerebrovascular_disease_occurrence,

  -- Coronary artery disease
  SUM(
    CASE
      WHEN p.CORONARYARTERYDISEASE_before_or_day_of_covid_indicator = 1
        OR p.CORONARYARTERYDISEASE_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS coronary_artery_disease_occurrence,

  -- Depression
  SUM(
    CASE
      WHEN p.DEPRESSION_before_or_day_of_covid_indicator = 1
        OR p.DEPRESSION_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS depression_occurrence,

  -- Diabetes with complications
  SUM(
    CASE
      WHEN p.DIABETESCOMPLICATED_before_or_day_of_covid_indicator = 1
        OR p.DIABETESCOMPLICATED_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS diabetes_complicated_occurrence,

  -- Heart failure
  SUM(
    CASE
      WHEN p.HEARTFAILURE_before_or_day_of_covid_indicator = 1
        OR p.HEARTFAILURE_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS heart_failure_occurrence,

  -- Hemiplegia or paraplegia
  SUM(
    CASE
      WHEN p.HEMIPLEGIAORPARAPLEGIA_before_or_day_of_covid_indicator = 1
        OR p.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS hemiplegia_paraplegia_occurrence,

  -- Myocardial infarction
  SUM(
    CASE
      WHEN p.MYOCARDIALINFARCTION_before_or_day_of_covid_indicator = 1
        OR p.MYOCARDIALINFARCTION_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS myocardial_infarction_occurrence,

  -- Psychosis
  SUM(
    CASE
      WHEN p.PSYCHOSIS_before_or_day_of_covid_indicator = 1
        OR p.PSYCHOSIS_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS psychosis_occurrence,

  -- Substance abuse
  SUM(
    CASE
      WHEN p.SUBSTANCEABUSE_before_or_day_of_covid_indicator = 1
        OR p.SUBSTANCEABUSE_post_covid_indicator = 1
      THEN 1
      ELSE 0
    END
  ) AS substance_abuse_occurrence,

  -- Any COVID vaccine (≥1 dose pre-/day-of OR post)
  SUM(
    CASE
      WHEN p.number_of_COVID_vaccine_doses_before_or_day_of_covid > 0
        OR p.number_of_COVID_vaccine_doses_post_covid > 0
      THEN 1
      ELSE 0
    END
  ) AS any_covid_vaccine_occurrence

FROM cohort_sumamryI AS c
LEFT JOIN Pts1_cl_summary_hy AS p
  ON c.person_id = p.person_id;

@transform_pandas(
    Output(rid="ri.vector.main.execute.2f62a869-2cd5-412f-8178-c8e6c0e078cd"),
    LR_Med=Input(rid="ri.foundry.main.dataset.666d15ca-cbfc-4168-a5c0-99820f854a0b")
)
SELECT *
FROM LR_Med
where drug_concept_id=='35605483'

