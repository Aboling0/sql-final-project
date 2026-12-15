# sql-final-project

My Intro to SQL Final Project.

I was tasked with making 5 SQL Queries, and ingesting my dataset, but what did I gain from this?

## Step 1: Ingest the data from kaggle.
I used the [Chocolate Sales Dataset](https://www.kaggle.com/datasets/ssssws/chocolate-sales-dataset-2023-2024?resource=download) from Kaggle. It was a mild pain to get it to behave, but it worked out.

I picked it both because chocolate seemed mildly interesting, and because I knew there would be something to learn here. Before we get into the queries, what is the data structure? 

> *Note: Used AI to help with writing this bit because it's repetitive, but rest assured I do understand the data structure. I also used it for formatting, but all takeaways are my own ideas.*

### The dataset has 5 tables:

- **customers** — demographics (gender, age, loyalty status)
- **products** — chocolate details (category, brand, weight, cocoa %)
- **sales** — transactions linking customers, products, and stores (with revenue, cost, profit)
- **stores** — locations (city, country, type)
- **calendar** — date dimensions (year, month, day, day of week)

`sales` connects `customers`, `products`, and `stores` via foreign keys. `calendar` links to `sales` through `order_date`.

## Step 2: Actually do some querying.

### Query 1: Top Products
Query 1 was merely asking "How many customers bought each kind of candy?", and the answer was:
Dark Chocolate 60% is the most bought, followed by White Chocolate 60%.

### Query 2: Customer Demographics
That's all well and good, but it doesn't tell us *who* is buying our chocolate, so I asked "Which demographic buys the most chocolate?" and the result is men who are 40, or 63. so that's who the next targeted ad should be made for.

### Query 3: Monthly Candy Sales
Next, I wondered... when would advertising be most effective? To know this, I should find out which month sells the most candy, so I can plan around it.
I saw mid-winter and mid-summer to be the high points.  Perhaps winter (December/January) due to holidays, and summer (July/August) due to tourism? Whatever the case, that's good to know.

### Query 4: Product Weight by Category
Then I wondered about shipping costs, which means asking about the average weight of products by category, and total products. I didn't quite get my original question's answer, but I got something more interesting. Praline has 53 products, the most of any chocolate category. Does it also get the most profit?

### Query 5: Profit by Category
So finally, I answered the question which category generates the most profit? The answer, unsurprisingly from the last answer I got, was Praline, followed closely by White. The least profitable chocolate was Milk, trailing at around half the total profit Praline makes

## Conclusion

Key takeaways:
- Target ads toward men aged 40 and 63,
- Plan advertisements to roll out around mid-winter and mid-summer peaks
- Prioritize Praline products for promotion
- Reevaluate our Milk chocolate advertising strategy, as it has the lowest profit


Q&A: 

Q: Why did I not add the data itself?

A: It's too large! I have supplied the link to the original above, if you wish to follow it, along with an image below proving I got it working.

<img width="257" height="664" alt="Screenshot 2026-12-14 at 11 09 41 PM" src="https://github.com/user-attachments/assets/1e4c1140-666b-4ba6-a29f-77488986194d" />

Q: Why did I decide not to continue following the original train of thought on Query 4?

A: Because I found a way more interesting question, and one that could actually be answered within the remaining time I had to finish this!
