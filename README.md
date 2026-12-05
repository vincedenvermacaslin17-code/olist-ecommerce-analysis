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
### Q1 How did monthly revenue grow, and is it still growing?
- Revenue is the price and freight of the delivered orders per month in BRL.
- No, it levelled off in 2018.
- Revenue grew from 127,482.37 BRL in January 2017 to a peak of 1,153,364.20 BRL in November 2017, about 9× higher.
- From January to August 2018, monthly revenue stayed between 0.97M and 1.13M BRL.
- The November peak might be Black Friday, but untested.

### Q2 Do high-revenue sellers get better reviews?
- The 2,965 sellers are split into 3 tiers by delivered revenue: high = the top quarter, medium = the middle half, low = the bottom quarter.
- No, high-revenue sellers have the lowest score: 4.13.
- All tiers are above 4: medium 4.21, low 4.16, high 4.13.
- The range is tight: only 0.08 between the highest and lowest which means they have almost the same average review scores and revenue tier barely affects review score. 
- Note that each seller counts equally in the tier average, so a seller with only one review has the same weight as a seller with hundreds of reviews.

### Q3 Does delivery time affect review score?
- Delivery time is the average delivery days for each review score.
- Orders with lower scores had longer delivery times on average: 20.85 days in review score of 1 in comparison to review score of 5 which delivery days are 10.22 in average, it was about twice as long.
- This doesn't prove that slow delivery causes low scores. 
- Customer location may affect both delivery days and review scores.

### Q4 How much revenue comes from repeat customers?
- A repeat customer is a customer with 2 or more delivered orders.
- One-time customers bring in 94.4% of delivered revenue, repeat only 5.6%.
- Repeat customers are only 3% of customers.
- Each repeat customer is worth about two one-time customers: 309 BRL vs 161 BRL per customer.
- Repeat customers spend less per order with a revenue per order of 146 BRL compared to 161 BRL of one-time customers.
- Olist could test a discount coupon for the second order, sent after the first delivery, and measure whether the repeat rate rises above 3%.

### Q5 Does revenue predict how often a product category gets complaints?
- The finding is based on 62 categories with at least 30 delivered orders. A complaint is a review score of 2 or lower.
- Complaint rate uses only orders with a review and revenue uses all the delivered orders.
- The correlation between revenue and complaint rate is 0.048, which means revenue doesn't predict complaint rate. 
- Categories with high revenue do not have a lower complaint rate. 
- The data shows only revenue, not profit, because it has no data on sellers' costs. 

## Limitations
- 2016 is excluded from Q1 because it only contains 3 months and November is missing.
- August 2018 may be undercounted. The data ends in early September 2018, so some late-August orders may not have been delivered yet.
- Q5 leaves out 1,382 uncategorised orders (no product category).

## Data
Olist dataset on Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce



