# Power BI measures
Import data/bookings_flat.csv and name the table Bookings. Set booking_date to Date, all monetary fields to Decimal or Whole Number. Create a date table with CALENDAR(DATE(2024,1,1),DATE(2025,12,31)), mark it as a date table, and relate its Date column to Bookings[booking_date] (one-to-many).

Create each measure separately:
```dax
Total Bookings = COUNTROWS(Bookings)
Fulfilled Bookings = CALCULATE([Total Bookings], Bookings[status] = "Fulfilled")
GBV = CALCULATE(SUM(Bookings[booking_value]), Bookings[status] = "Fulfilled")
Revenue = SUM(Bookings[platform_revenue])
Gross Profit = SUM(Bookings[gross_profit])
Cancelled Bookings = CALCULATE([Total Bookings], Bookings[status] = "Cancelled")
Cancellation Rate = DIVIDE([Cancelled Bookings], [Total Bookings])
Gross Margin = DIVIDE([Gross Profit], [Revenue])
Active Agents = DISTINCTCOUNT(Bookings[agent_id])
Fulfilment Rate = DIVIDE([Fulfilled Bookings], [Total Bookings])
Refunds = SUM(Bookings[refund_amount])
Previous Month Revenue = CALCULATE([Revenue], DATEADD('Calendar'[Date], -1, MONTH))
MoM Growth = DIVIDE([Revenue] - [Previous Month Revenue], [Previous Month Revenue])
```
Name the date table Calendar. Format ratios as percentages and money in INR. Use Calendar dates in slicers and time series.
Page 1 Executive: five KPI cards, monthly revenue line, product profit bar, status donut, date/product slicers.
Page 2 Agents: agency revenue bar (top 10), city revenue, active agents card, agent table.
Page 3 Operations: destination cancellation rate bar, supplier fulfilment table, refund reason chart. Include booking counts to contextualize rates.
Save as TravelPulse.pbix. These are build instructions, not a native PBIX file.
