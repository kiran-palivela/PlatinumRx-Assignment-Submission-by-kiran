SELECT
  sales_channel,
  SUM(amount) AS total_revenue
FROM
  clinic_sales
WHERE
  datetime >= '2021-01-01'
  AND datetime < '2022-01-01'
GROUP BY
  sales_channel;
----------------------------------
SELECT
  uid,
  SUM(amount) AS total_spent
FROM
  clinic_sales
WHERE
  datetime >= '2021-01-01'
  AND datetime < '2022-01-01'
GROUP BY
  uid
ORDER BY
  total_spent DESC
LIMIT
  10;
--------------------------------------------
WITH revenue AS (
  SELECT
    strftime('%m', datetime) AS MONTH,
    SUM(amount) AS total_revenue
  FROM
    clinic_sales
  WHERE
    datetime >= '2021-01-01'
    AND datetime < '2022-01-01'
  GROUP BY
    strftime('%m', datetime)
),
expenses_cte AS (
  SELECT
    strftime('%m', datetime) AS MONTH,
    SUM(amount) AS total_expense
  FROM
    expenses
  WHERE
    datetime >= '2021-01-01'
    AND datetime < '2022-01-01'
  GROUP BY
    strftime('%m', datetime)
)
SELECT
  r.month,
  r.total_revenue,
  COALESCE(e.total_expense, 0) AS total_expense,
  (r.total_revenue - COALESCE(e.total_expense, 0)) AS profit,
  CASE
    WHEN (r.total_revenue - COALESCE(e.total_expense, 0)) > 0 THEN 'PROFITABLE'
    ELSE 'NOT PROFITABLE'
  END AS STATUS
FROM
  revenue r
  LEFT JOIN expenses_cte e ON r.month = e.month
ORDER BY
  r.month;
----------------------------------------
WITH profit_calc AS (
  SELECT
    c.city,
    cs.cid,
    SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
  FROM
    clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
  WHERE
    strftime('%m', cs.datetime) = '09'
    AND strftime('%Y', cs.datetime) = '2021'
  GROUP BY
    c.city,
    cs.cid
),
ranked AS (
  SELECT
    *,
    RANK() OVER (
      PARTITION BY city
      ORDER BY
        profit DESC
    ) AS rnk
  FROM
    profit_calc
)
SELECT
  city,
  cid,
  profit
FROM
  ranked
WHERE
  rnk = 1;
---------------------------------------------------
WITH profit_calc AS (
  SELECT
    c.state,
    cs.cid,
    SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
  FROM
    clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
  WHERE
    strftime('%m', cs.datetime) = '09'
    AND strftime('%Y', cs.datetime) = '2021'
  GROUP BY
    c.state,
    cs.cid
),
ranked AS (
  SELECT
    *,
    DENSE_RANK() OVER (
      PARTITION BY state
      ORDER BY
        profit ASC
    ) AS rnk
  FROM
    profit_calc
)
SELECT
  state,
  cid,
  profit
FROM
  ranked
WHERE
  rnk = 2;
-----------------------------------