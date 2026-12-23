SHOW MODELS IN SCHEMA SNOWFLAKE.MODELS;

--------Method 1 calling AI_COMPLETE--------------------------------------------
SELECT AI_COMPLETE('openai-gpt-5','Explain Data Ingestion techniques in detial 
on snowflake platform less than 400 words') as RESPONSE ;
-------------------Method 2 AI_COMPLETE----------------------------------------
CREATE OR REPLACE DATABASE CORTEX_AI_FUNCTIONSDB;
CREATE OR REPLACE SCHEMA CORTEX_AI_FUNCTIONSDB.RAW;

CREATE OR REPLACE TABLE PRODUCTREVIEWTBL(product_name string,reviews varchar(500));

INSERT INTO PRODUCTREVIEWTBL(product_name,reviews) VALUES('CHAIR','Great Chair');
INSERT INTO PRODUCTREVIEWTBL(product_name,reviews) VALUES('Laptop','okay and very expensive');

select * from PRODUCTREVIEWTBL;

---Analyze Sentiment of review -2nd Method--AI_COMPLETE-------
SELECT reviews,product_name,
AI_COMPLETE('openai-gpt-5','Classsify the sentiments in the review:' ||reviews) as 
sentiment 
from productreviewtbl

----------------3rd method ---AI_COMPLETE on Images----

CREATE OR REPLACE STAGE CORTEX_AI_FUNCTIONSFINALSTAGE;

LIST @CORTEX_AI_FUNCTIONSFINALSTAGE;

--'@"CORTEX_AI_FUNCTIONSDB"."RAW"."CORTEX_AI_FUNCTIONSFINALSTAGE"/Snowflake Data Unloading_ Zero to Hero.png'

SELECT AI_COMPLETE('openai-gpt-5','Describe this image in detail in less than 200 words',TO_FILE('@CORTEX_AI_FUNCTIONSFINALSTAGE','Snowflake Data Unloading_ Zero to Hero.png')) as response;

-----4th --- AI_COMPLETE-----









SELECT AI_COMPLETE(
model => 'openai-gpt-5',
prompt =>'Explain Data Ingestion techniques in detial on snowflake platform less than 400 words',
model_parameters => {'temperature':0.2,'max_tokens':500},
show_details => TRUE
)
AS response 




