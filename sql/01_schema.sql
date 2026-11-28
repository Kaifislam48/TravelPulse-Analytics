CREATE TABLE dim_agents(agent_id integer PRIMARY KEY, agency_name text NOT NULL, city text NOT NULL);
CREATE TABLE dim_suppliers(supplier_id integer PRIMARY KEY, supplier_name text NOT NULL, product_type text NOT NULL);
CREATE TABLE dim_destinations(destination_id integer PRIMARY KEY, destination text NOT NULL, country text NOT NULL);
CREATE TABLE fact_bookings(booking_id integer PRIMARY KEY, booking_date date NOT NULL, agent_id integer REFERENCES dim_agents, supplier_id integer REFERENCES dim_suppliers, destination_id integer REFERENCES dim_destinations, product_type text NOT NULL, status text NOT NULL CHECK(status IN ('Fulfilled','Cancelled','Failed')), booking_value numeric NOT NULL CHECK(booking_value>=0), supplier_cost numeric NOT NULL, platform_revenue numeric NOT NULL, direct_cost numeric NOT NULL, gross_profit numeric NOT NULL CHECK(gross_profit=platform_revenue-direct_cost), refund_amount numeric NOT NULL, cancellation_reason text, refund_days integer);
CREATE INDEX booking_date_idx ON fact_bookings(booking_date);
CREATE INDEX booking_agent_idx ON fact_bookings(agent_id);
