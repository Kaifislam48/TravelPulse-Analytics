\copy dim_agents FROM 'data/dim_agents.csv' CSV HEADER
\copy dim_suppliers FROM 'data/dim_suppliers.csv' CSV HEADER
\copy dim_destinations FROM 'data/dim_destinations.csv' CSV HEADER
\copy fact_bookings FROM 'data/fact_bookings.csv' CSV HEADER
CREATE VIEW booking_analysis AS SELECT b.*,a.agency_name,a.city AS agent_city,s.supplier_name,d.destination,d.country,to_char(booking_date,'YYYY-MM') AS month FROM fact_bookings b JOIN dim_agents a USING(agent_id) JOIN dim_suppliers s USING(supplier_id) JOIN dim_destinations d USING(destination_id);
