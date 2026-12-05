# Video Game Sales and Review Analysis (SQL)

## Overview
This project uses SQL to explore which games, genres, publishers and release years earn the most revenue, and how players engage with games through reviews.

## Questions
1. Which 5 games earn the most revenue?
2. Which 3 genres earn the most revenue?
3. Which release year earns the most revenue?
4. Which 5 publishers earn the most revenue?
5. What percentage of purchasers leave a review, per game and on average?
6. What share of those reviews are in English?
7. Which games and genres have the highest and lowest share of "helpful" and "funny" tags?

## Data
| Table | Contents | Key columns used |
|---|---|---|
| `games_description` | Game details | `game_id`, `game_name`, `genre`, `publisher`, `year_released` |
| `games_revenue` | Sales | `game_id`, `number_of_purchases`, `unit_price` |
| `games_reviews` | Review activity | `game_id`, `number_of_reviews_from_purchased_people`, `number_of_english_reviews`, `helpful`, `funny` |

**Source:** [add where the data came from]

## Approach
- **Cleaning:** standardised genre labels ("Actioned" to "Action", "Strategies" to "Strategy")
- **Revenue:** number of purchases × unit price, summed by game, genre, year and publisher
- **Review percentage:** reviews from purchasers ÷ number of purchases × 100
- **Engagement ratios:** helpful or funny tags ÷ reviews from purchasers × 100. Genre figures divide the genre totals.
- **Averages:** the average review and English review percentages give each game equal weight

## SQL skills shown
`UPDATE`, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, aggregate functions (`SUM`, `AVG`, `MIN`, `MAX`), subqueries, `ORDER BY` with `LIMIT`, `ROUND`

## Key findings
| Question | Result |
|---|---|
| Top game by revenue | [game, revenue] |
| Top 3 genres | [genres, revenue] |
| Top release year | [year, revenue] |
| Top publisher | [publisher, revenue] |
| Average review percentage | [x%] |
| Average English review percentage | [x%] |
| Helpful tags: highest and lowest genre | [genres, %] |
| Funny tags: highest and lowest genre | [genres, %] |

## What this means
- [One finding and what a games business could do about it]
- [A second finding]
- [A limitation of the data, or what you would analyse next]

## How to run
1. Open MySQL and run the first two lines of `games_analysis.sql` to create the `games` schema.
2. Import the three tables into it.
3. Run the remaining queries in order.
