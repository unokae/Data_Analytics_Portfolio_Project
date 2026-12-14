create table DIM_DATE
( 
transaction_date	date not null,	
date_key		varchar2(10) not null,	
day_of_month		varchar2(3),	
day_of_week_number	varchar2(3),	
day_name		varchar2(10),	
day_short_name		varchar2(3),	
day_of_year		varchar2(3),	
week_of_year		varchar2(3),	
month_number		varchar2(3),	
month_name		varchar2(10),	
month_short_name	varchar2(3),	
date_year		varchar2(4),	
quarter_number		varchar2(1),	
quarter_name		varchar2(10),	
year_quarter		varchar2(10),	
year_month		varchar2(10),
year_month_number	varchar2(10),	
month_start_date	date,	
month_end_date		date,
quarter_start_date	date,	
quarter_end_date	date,	
year_start_date		date,	
year_end_date		date,	
is_weekend		varchar2(5),	
is_month_start		varchar2(5),	
is_month_end		varchar2(5),	
is_quarter_end		varchar2(5),	
is_year_end		varchar2(5),
constraint DIM_DATE_PDK primary key (date_key),
constraint DIM_DATE_UTD unique (transaction_date),
constraint DIM_DATE_CQN check (quarter_number in ('1','2','3','4')),
constraint DIM_DATE_CWE check (is_weekend in ('true','false')),
constraint DIM_DATE_CMS check (is_month_start in ('true','false')),
constraint DIM_DATE_CME check (is_month_end in ('true','false')),
constraint DIM_DATE_CQE check (is_quarter_end in ('true','false')),
constraint DIM_DATE_CYE check (is_year_end in ('true','false'))
)
/

create table DIM_REGION
(
region_code	varchar2(10) not null,
region_name	varchar2(50) not null,
constraint DIM_REGION_PRC primary key (region_code)
)
/

create table DIM_COUNTRY
(
country_code	varchar2(10) not null,
country_name	varchar2(50) not null,
latitude	number(10,7),
longitude	number(10,7), 
region_code	varchar2(10),
constraint DIM_COUNTRY_PCC primary key (country_code),
constraint DIM_COUNTRY_FRC foreign key (region_code) references DIM_REGION (region_code)
)
/

create table DIM_CEDANT
(             
cedant_code  	varchar2(10) not null,                                     
cedant_name    	varchar2(50) not null, 
partner_type    varchar2(3),        
country_code    varchar2(10),
constraint DIM_CEDANT_PCC primary key (cedant_code),
constraint DIM_CEDANT_FCC foreign key (country_code) references DIM_COUNTRY (country_code),
constraint DIM_CEDANT_CPT check (partner_type in ('IBP','BBP'))
)
/

create table DIM_BROKER
(             
broker_code  	varchar2(10) not null,                                     
broker_name    	varchar2(50) not null, 
partner_type    varchar2(3),         
constraint DIM_BROKER_PBC primary key (broker_code),
constraint DIM_BROKER_CPT check (partner_type in ('IBP','BBP'))
)
/

create table DIM_CURRENCY
(
currency_code	varchar2(10) not null,
currency_name   varchar2(50) not null,
base_currency   varchar2(1),
constraint DIM_CURRENCY_PCC primary key (currency_code),
constraint DIM_CURRENCY_CPT check (base_currency in ('Y','N'))
)
/

create table DIM_BUSINESS_CLASS
(
class_code	varchar2(10) not null,
class_name	varchar2(50) not null,
constraint DIM_BUSINESS_CLASS_PCC primary key (class_code)
)
/

create table DIM_BUSINESS_TYPE
(
business_type	varchar2(10) not null,
description	varchar2(50) not null,
constraint DIM_BUSINESS_TYPE_PBT primary key (business_type)
)
/


create table DIM_BUSINESS_CATEGORY
(
category_code	varchar2(10) not null,
category_name	varchar2(50) not null,
constraint DIM_BUSINESS_CATEGORY_PCC primary key (category_code)
)
/

create table DIM_TREATY_TYPE
(
treaty_type	varchar2(10) not null,
description	varchar2(50) not null,
constraint DIM_TREATY_TYPE_PTT primary key (treaty_type)
)
/

create table FCT_PREMIUM_INCOME
(
document_source			varchar2(20),
document_number			varchar2(20) not null,
transaction_date		date,
covernote_number		varchar2(20),
reins_start_date		date,
reins_end_date			date,
financial_year          	varchar2(4),
financial_quarter       	varchar2(1),		
cedant_code			varchar2(10),
broker_code			varchar2(10),
business_type			varchar2(10),
category_code			varchar2(10),
treaty_type			varchar2(10),
class_code			varchar2(10),
region_code			varchar2(10),
country_code			varchar2(10),
trans_currency_code		varchar2(10),
currency_conversion_rate	number,
payment_currency_code		varchar2(10),
currency_exchange_rate		number,
sum_insured            		number,
gross_premium           	number,
commission      		number,
brokerage        		number,
vat              		number,
claims          		number,
net_premium             	number,
constraint FCT_PREMIUM_INCOME_PDN primary key (document_number),
constraint FCT_PREMIUM_INCOME_FRE foreign key (region_code) references DIM_REGION (region_code),
constraint FCT_PREMIUM_INCOME_FCO foreign key (country_code) references DIM_COUNTRY (country_code),
constraint FCT_PREMIUM_INCOME_FBR foreign key (broker_code) references DIM_BROKER (broker_code),
constraint FCT_PREMIUM_INCOME_FCE foreign key (cedant_code) references DIM_CEDANT (cedant_code),
constraint FCT_PREMIUM_INCOME_FBU foreign key (business_type) references DIM_BUSINESS_TYPE (business_type),
constraint FCT_PREMIUM_INCOME_FCA foreign key (category_code) references DIM_BUSINESS_CATEGORY (category_code),
constraint FCT_PREMIUM_INCOME_FTR foreign key (treaty_type) references DIM_TREATY_TYPE (treaty_type),
constraint FCT_PREMIUM_INCOME_FCL foreign key (class_code) references DIM_BUSINESS_CLASS (class_code),
constraint FCT_PREMIUM_INCOME_FTC foreign key (trans_currency_code) references DIM_CURRENCY (currency_code),
constraint FCT_PREMIUM_INCOME_FPA foreign key (payment_currency_code) references DIM_CURRENCY (currency_code),
constraint FCT_PREMIUM_INCOME_CFQ check (financial_quarter in ('1','2','3','4'))
)