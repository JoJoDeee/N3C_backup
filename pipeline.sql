

@transform_pandas(
    Output(rid="ri.vector.main.execute.545c9bfb-4fd3-4a6b-acfa-0c5d8441e27f"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.97164f68-a9ef-42f9-ac75-f62d06ce6374")
)
SELECT *
FROM Pts1_cl_summary_hy
where pasc_lbl=1
and pasc_start_date> first_diagnosis_date

@transform_pandas(
    Output(rid="ri.vector.main.execute.45b0beae-ce13-4433-b3f9-443b04ef2e59"),
    Pts1_cl_summary_hy=Input(rid="ri.foundry.main.dataset.97164f68-a9ef-42f9-ac75-f62d06ce6374")
)
SELECT *
FROM Pts1_cl_summary_hy a
where pasc_lbl=0
and a.Long_COVID_clinic_visit_post_covid_indicator=0 ---- =1: 2191 rows, will drop from my controls, will not add to cases now
and (a.PEPTICULCER_post_covid_indicator=0 or (a.PEPTICULCER_post_covid_indicator=1 and a.PEPTICULCER_before_covid_indicator=1))----- PU after COVID but not before 16753, and PU before and after 25095, exclude those
and (a.MILDLIVERDISEASE_post_covid_indicator=0 or (a.MILDLIVERDISEASE_post_covid_indicator=1 and a.MILDLIVERDISEASE_before_covid_indicator=1)) 
and (a.MODERATESEVERELIVERDISEASE_post_covid_indicator=0 or (a.MODERATESEVERELIVERDISEASE_post_covid_indicator=1 and a.MODERATESEVERELIVERDISEASE_before_covid_indicator=1)) 
and (a.THALASSEMIA_post_covid_indicator=0 or (a.THALASSEMIA_post_covid_indicator=1 and a.THALASSEMIA_before_covid_indicator=1)) 
and (a.RHEUMATOLOGICDISEASE_post_covid_indicator=0 or (a.RHEUMATOLOGICDISEASE_post_covid_indicator=1 and a.RHEUMATOLOGICDISEASE_before_covid_indicator=1)) 
and (a.DEMENTIA_post_covid_indicator=0 or (a.DEMENTIA_post_covid_indicator=1 and a.DEMENTIA_before_covid_indicator=1)) 
and (a.CONGESTIVEHEARTFAILURE_post_covid_indicator=0 or (a.CONGESTIVEHEARTFAILURE_post_covid_indicator=1 and a.CONGESTIVEHEARTFAILURE_before_covid_indicator=1)) 
and (a.KIDNEYDISEASE_post_covid_indicator=0 or (a.KIDNEYDISEASE_post_covid_indicator=1 and a.KIDNEYDISEASE_before_covid_indicator=1)) 
and (a.DIABETESCOMPLICATED_post_covid_indicator=0 or (a.DIABETESCOMPLICATED_post_covid_indicator=1 and a.DIABETESCOMPLICATED_before_covid_indicator=1)) 
and (a.CEREBROVASCULARDISEASE_post_covid_indicator=0 or (a.CEREBROVASCULARDISEASE_post_covid_indicator=1 and a.CEREBROVASCULARDISEASE_before_covid_indicator=1)) 
and (a.PERIPHERALVASCULARDISEASE_post_covid_indicator=0 or (a.PERIPHERALVASCULARDISEASE_post_covid_indicator=1 and a.PERIPHERALVASCULARDISEASE_before_covid_indicator=1)) 
and (a.HEARTFAILURE_post_covid_indicator=0 or (a.HEARTFAILURE_post_covid_indicator=1 and a.HEARTFAILURE_before_covid_indicator=1)) 
and (a.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator=0 or (a.HEMIPLEGIAORPARAPLEGIA_post_covid_indicator=1 and a.HEMIPLEGIAORPARAPLEGIA_before_covid_indicator=1)) 
and (a.PSYCHOSIS_post_covid_indicator=0 or (a.PSYCHOSIS_post_covid_indicator=1 and a.PSYCHOSIS_before_covid_indicator=1)) 
and (a.CORONARYARTERYDISEASE_post_covid_indicator=0 or (a.CORONARYARTERYDISEASE_post_covid_indicator=1 and a.CORONARYARTERYDISEASE_before_covid_indicator=1)) 
and (a.DEPRESSION_post_covid_indicator=0 or (a.DEPRESSION_post_covid_indicator=1 and a.DEPRESSION_before_covid_indicator=1)) 
and (a.CHRONICLUNGDISEASE_post_covid_indicator=0 or (a.CHRONICLUNGDISEASE_post_covid_indicator=1 and a.CHRONICLUNGDISEASE_before_covid_indicator=1)) 
and (a.SICKLECELLDISEASE_post_covid_indicator=0 or (a.SICKLECELLDISEASE_post_covid_indicator=1 and a.SICKLECELLDISEASE_before_covid_indicator=1)) 
and (a.MYOCARDIALINFARCTION_post_covid_indicator=0 or (a.MYOCARDIALINFARCTION_post_covid_indicator=1 and a.MYOCARDIALINFARCTION_before_covid_indicator=1)) 
and (a.DIABETESUNCOMPLICATED_post_covid_indicator=0 or (a.DIABETESUNCOMPLICATED_post_covid_indicator=1 and a.DIABETESUNCOMPLICATED_before_covid_indicator=1)) 
and (a.CARDIOMYOPATHIES_post_covid_indicator=0 or (a.CARDIOMYOPATHIES_post_covid_indicator=1 and a.CARDIOMYOPATHIES_before_covid_indicator=1)) 
and (a.HYPERTENSION_post_covid_indicator=0 or (a.HYPERTENSION_post_covid_indicator=1 and a.HYPERTENSION_before_covid_indicator=1)) 
and (a.OTHERIMMUNOCOMPROMISED_post_covid_indicator=0 or (a.OTHERIMMUNOCOMPROMISED_post_covid_indicator=1 and a.OTHERIMMUNOCOMPROMISED_before_covid_indicator=1)) 
and (a.PULMONARYEMBOLISM_post_covid_indicator=0 or (a.PULMONARYEMBOLISM_post_covid_indicator=1 and a.PULMONARYEMBOLISM_before_covid_indicator=1)) 

-------------------5,491,245 ctrls

@transform_pandas(
    Output(rid="ri.vector.main.execute.3cd98714-ee67-4688-a055-eff9b00380ee"),
    concept=Input(rid="ri.foundry.main.dataset.5cb3c4a3-327a-47bf-a8bf-daf0cafe6772")
)
SELECT *
FROM concept
where concept_id = 35207173

