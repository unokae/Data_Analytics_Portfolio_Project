insert into alpha.fct_premium_income
(
document_source,		
document_number,		
transaction_date,	
covernote_number,	
reins_start_date,	
reins_end_date,		
financial_year,          
financial_quarter,       
cedant_code,		
broker_code,		
business_type,		
category_code,		
treaty_type,		
class_code,		
region_code,		
country_code,		
trans_currency_code,	
currency_conversion_rate,
payment_currency_code,	
currency_exchange_rate,	          	
gross_premium,          
commission,      	
brokerage,        	
vat,              	
claims,          	
net_premium)            
select
document_source,
document_number,
transaction_date,
covernote_number,
reins_start_date,
reins_end_date,
financial_year,
financial_quarter,
cedant_code,
broker_code,
decode(business_type,'F','F','N','T','P','T','') business_type,
decode(business_type,'F','F','N','N','P','P','') category_code,
decode(business_type,'N','N','P','P','') treaty_type,
class_code,
region_code,
country_code,
trans_currency_code,
conversion_rate currency_conversion_rate,
pay_currency_code payment_currency_code,
exchange_rate currency_exchange_rate,
round(nvl(trans_gross_premium,0)     * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) gross_premium,
round(nvl(trans_commission_amount,0) * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) commission,
round(nvl(trams_brokerage_amount,0)  * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) brokerage, 
round(nvl(trans_vat_amount,0)        * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) vat,  
round(nvl(trans_claim_amount,0)      * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) claims, 
round(nvl(trans_gross_premium,0)     * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) -
round(nvl(trans_commission_amount,0) * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) -
round(nvl(trams_brokerage_amount,0)  * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) -
round(nvl(trans_vat_amount,0)        * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) -  
round(nvl(trans_claim_amount,0)      * nvl(exchange_rate,0) * nvl(conversion_rate,1),2) net_premium
from extend.r_nls_premium_income
where to_char(reins_start_date,'YYYY') in ('2023','2024')
order by transaction_date
/
