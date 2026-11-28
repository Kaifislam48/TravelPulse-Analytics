# Tableau Public
Connect to data/bookings_flat.csv. Set booking_date to Date. Create calculated fields:
Cancellation Rate: SUM(IF [status] = 'Cancelled' THEN 1 ELSE 0 END)/COUNT([booking_id])
Fulfilment Rate: SUM(IF [status] = 'Fulfilled' THEN 1 ELSE 0 END)/COUNT([booking_id])
Revenue: SUM([platform_revenue])
Profit: SUM([gross_profit])
Build worksheets: destination vs Profit (bar), destination vs Cancellation Rate (bar), month of booking_date vs Revenue (line). Add date and product filters, show booking counts in tooltips. Combine in one dashboard. Save to Tableau Public or local workbook where supported; publish only the synthetic data. Native workbook not included.
