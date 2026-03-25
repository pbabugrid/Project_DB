CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           name VARCHAR(100) NOT NULL,
                           address TEXT NOT NULL,
                           email VARCHAR(100),
                           created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE meters (
                        meter_id SERIAL PRIMARY KEY,
                        customer_id INT NOT NULL,
                        meter_number VARCHAR(50) UNIQUE NOT NULL,
                        installation_date DATE,
                        status VARCHAR(20) DEFAULT 'ACTIVE',
                        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE meter_readings (
                                reading_id SERIAL PRIMARY KEY,
                                meter_id INT NOT NULL,
                                reading_timestamp TIMESTAMP NOT NULL,
                                units_consumed DOUBLE PRECISION NOT NULL,
                                validation_status VARCHAR(20) DEFAULT 'PENDING',
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                FOREIGN KEY (meter_id) REFERENCES meters(meter_id)
);
CREATE TABLE pricing_strategies (
                                    strategy_id SERIAL PRIMARY KEY,
                                    strategy_name VARCHAR(50) UNIQUE NOT NULL,
                                    description TEXT
);
CREATE TABLE pricing_rules (
                               rule_id SERIAL PRIMARY KEY,
                               strategy_id INT NOT NULL,
                               start_hour INT,
                               end_hour INT,
                               price_per_unit NUMERIC(10,4) NOT NULL,
                               FOREIGN KEY (strategy_id) REFERENCES pricing_strategies(strategy_id)
);
CREATE TABLE bills (
                       bill_id SERIAL PRIMARY KEY,
                       customer_id INT NOT NULL,
                       billing_start DATE NOT NULL,
                       billing_end DATE NOT NULL,
                       total_units DOUBLE PRECISION,
                       total_amount NUMERIC(12,2),
                       bill_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                       status VARCHAR(20) DEFAULT 'GENERATED',
                       FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE bill_items (
                            bill_item_id SERIAL PRIMARY KEY,
                            bill_id INT NOT NULL,
                            reading_id INT,
                            units DOUBLE PRECISION,
                            price_per_unit NUMERIC(10,4),
                            cost NUMERIC(12,2),
                            strategy_id INT,
                            FOREIGN KEY (bill_id) REFERENCES bills(bill_id),
                            FOREIGN KEY (reading_id) REFERENCES meter_readings(reading_id),
                            FOREIGN KEY (strategy_id) REFERENCES pricing_strategies(strategy_id)
);