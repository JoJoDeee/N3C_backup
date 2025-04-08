

@transform_pandas(
    Output(rid="ri.foundry.main.dataset.f44a39fd-75e1-4937-8061-6ca83c9771a4"),
    LR_data_LOL_Dev=Input(rid="ri.foundry.main.dataset.b1675c85-e8ea-44aa-ad20-4f8e020e1a87")
)
from pyspark.sql.functions import *
from pyspark.sql import *

def dev_data_rand_split(LR_data_LOL_Dev):
    ##cases
    unique_cases= LR_data_LOL_Dev.filter( slice('label', 1,1)[0]==1).select('person_id',slice('label', 1,1)[0].alias('lbl')).distinct()
    cacnt = unique_cases.count()    
    canTest = int(0.2 * cacnt)
    canValid = int(0.1 * cacnt)
    w1=Window.orderBy(rand())
    unique_cases_2 = unique_cases.withColumn('id', monotonically_increasing_id())
    unique_cases_2 = unique_cases_2.withColumn("row_number",row_number().over(w1))#.show()
    unique_cases_2 = unique_cases_2.withColumn('subset', when(col("row_number")<canTest, "Test").when((col("row_number")>canTest) & (col("row_number")<canTest+canValid), "Valid").otherwise("Train"))#.show()
    ##ctrls
    unique_ctrls= LR_data_LOL_Dev.filter( slice('label', 1,1)[0]==0).select('person_id',slice('label', 1,1)[0].alias('lbl')).distinct()
    ctcnt = unique_ctrls.count()    
    ctnTest = int(0.2 * ctcnt)
    ctnValid = int(0.1 * ctcnt)
    w2=Window.orderBy(rand())
    unique_ctrls_2 = unique_ctrls.withColumn('id', monotonically_increasing_id())
    unique_ctrls_2 = unique_ctrls_2.withColumn("row_number",row_number().over(w2))#.show()
    unique_ctrls_2 = unique_ctrls_2.withColumn('subset', when(col("row_number")<ctnTest, "Test").when((col("row_number")>ctnTest) & (col("row_number")<ctnTest+ctnValid), "Valid").otherwise("Train"))#.show()
    ### union
    unique_pts_2= unique_cases_2.union(unique_ctrls_2)
    #unique_pts_2.show()
    return unique_pts_2

