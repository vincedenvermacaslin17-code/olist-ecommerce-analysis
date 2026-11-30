# Brazilian E-Commerce Analysis (Olist, 2016–2018)

Analysis of sales data from Olist, a Brazilian e-commerce marketplace, using SQL and Python to understand revenue growth and customer satisfaction.

## Questions

1. How did monthly revenue grow, and is it still growing?
2. Do high-revenue sellers get better reviews?
3. Does delivery time affect review score?
4. How much revenue comes from repeat customers?
5. Does revenue predict how often a product category gets complaints?

## Tools
MySQL (cleaning + analysis) and Python — pandas, matplotlib (validation + charts)

## Findings
### Q4
- A repeat customer is a customer with 2 or more delivered orders
- One-time customers bring in 94.4% of delivered revenue, repeat only 5.6%.
- Olist doesn't depend on returning customers
- There is a massive percentage gap between the two customer types (one-time and repeat customer) but that does not consider how many customers are in each group.

### Q5
- The finding is based on 62 categories with at least 30 delivered orders. A complaint is a review score of 2 or lower.
- The correlation between revenue and complaint rate is 0.048, which means revenue doesn't predict complaint rate. 
- Categories with high revenue do not have a lower complaint rate. 
- The data shows only revenue, not profit, because it has no data on sellers' costs. 


## Data
Olist dataset on Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Status
Work in progress — findings write-up coming.

