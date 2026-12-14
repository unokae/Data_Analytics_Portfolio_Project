insert into alpha.dim_region(region_code,region_name)
select region_code, description
from extend.e_set_region
order by description
/

insert into alpha.dim_country(country_code,country_name,latitude,longitude,region_code)
select country_code, description,latitude,longitude,region_code
from extend.e_set_country
order by description
/

insert into alpha.dim_cedant(cedant_code,cedant_name,partner_type,country_code)
select cedant_code, full_name, 'IBP' partner_type, country_code
from extend.e_set_cedant
where broker_indicator = 'N'
order by full_name
/

insert into alpha.dim_broker(broker_code,broker_name,partner_type)
select cedant_code, full_name, 'BBP' partner_type
from extend.e_set_cedant
where broker_indicator = 'Y'
order by full_name
/

insert into alpha.dim_currency(currency_code,currency_name,base_currency)
select currency_code, description, decode(currency_code,'NGN','Y','N') base_currency
from extend.e_set_currency
order by description
/

insert into alpha.dim_business_class(class_code,class_name)
select class_code, description
from extend.e_set_business_class
where description is not null
order by description
/

insert into alpha.dim_business_type(business_type,description)
values('F','Facultative')
/
insert into alpha.dim_business_type(business_type,description)
values('T','Treaty')
/

insert into alpha.dim_business_category(category_code,category_name)
values('F','Facultative')
/
insert into alpha.dim_business_category(category_code,category_name)
values('N','Non-Proportional')
/
insert into alpha.dim_business_category(category_code,category_name)
values('P','Proportional')
/

insert into alpha.dim_treaty_type(treaty_type,description)
values('N','Non-Proportional')
/
insert into alpha.dim_treaty_type(treaty_type,description)
values('P','Proportional')
/
commit
/


















