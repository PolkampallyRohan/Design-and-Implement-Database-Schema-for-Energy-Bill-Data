-- sample_data.sql
-- Sample PostgreSQL data for the energy bill schema.
-- Run schema.sql before running this script.

BEGIN;

INSERT INTO customers (
    customer_id,
    customer_number,
    full_name,
    email,
    phone,
    service_address_line1,
    city,
    state_code,
    postal_code
) VALUES
    (
        1,
        'CUST-1001',
        'Jordan Lee',
        'jordan.lee@example.com',
        '617-555-0142',
        '42 Maple Street',
        'Brookline',
        'MA',
        '02446'
    ),
    (
        2,
        'CUST-1002',
        'Priya Shah',
        'priya.shah@example.com',
        '312-555-0186',
        '815 North Lake Avenue',
        'Chicago',
        'IL',
        '60611'
    );

INSERT INTO utility_bills (
    bill_id,
    customer_id,
    utility_provider,
    account_number,
    meter_number,
    bill_date,
    billing_period_start,
    billing_period_end,
    due_date,
    total_consumption_kwh,
    energy_charge,
    taxes_and_fees,
    total_amount_due,
    currency_code,
    bill_status,
    source_file_name
) VALUES
    (
        1,
        1,
        'Massachusetts Electric',
        'ACCT-784521',
        '222013-415507',
        DATE '2024-01-02',
        DATE '2023-11-21',
        DATE '2023-12-20',
        DATE '2024-01-17',
        160.000,
        276.40,
        24.00,
        300.40,
        'USD',
        'paid',
        'Bill_1.pdf'
    ),
    (
        2,
        2,
        'Midwest Power Company',
        'ACCT-992814',
        '0123456789',
        DATE '2024-12-20',
        DATE '2024-11-13',
        DATE '2024-12-13',
        DATE '2025-01-12',
        749.000,
        261.66,
        22.50,
        284.16,
        'USD',
        'issued',
        'Bill_2.pdf'
    ),
    (
        3,
        1,
        'Massachusetts Electric',
        'ACCT-784521',
        '222013-415507',
        DATE '2024-02-01',
        DATE '2023-12-21',
        DATE '2024-01-20',
        DATE '2024-02-16',
        190.000,
        294.50,
        25.25,
        319.75,
        'USD',
        'issued',
        'Bill_3.pdf'
    );

INSERT INTO consumption_readings (
    reading_id,
    bill_id,
    reading_date,
    reading_type,
    meter_reading_kwh,
    interval_consumption_kwh,
    estimated
) VALUES
    (1, 1, DATE '2023-11-21', 'start', 15420.000, NULL, FALSE),
    (2, 1, DATE '2023-12-20', 'end', 15580.000, 160.000, FALSE),
    (3, 2, DATE '2024-11-13', 'start', 28310.000, NULL, FALSE),
    (4, 2, DATE '2024-12-13', 'end', 29059.000, 749.000, FALSE),
    (5, 3, DATE '2023-12-21', 'start', 15580.000, NULL, FALSE),
    (6, 3, DATE '2024-01-20', 'end', 15770.000, 190.000, FALSE);

INSERT INTO energy_insights (
    insight_id,
    customer_id,
    bill_id,
    insight_type,
    insight_period_start,
    insight_period_end,
    metric_value,
    metric_unit,
    summary,
    confidence_score
) VALUES
    (
        1,
        1,
        3,
        'usage_trend',
        DATE '2023-11-21',
        DATE '2024-01-20',
        18.750,
        'percent',
        'Electricity usage increased by 18.75% compared with the previous billing period.',
        0.950
    ),
    (
        2,
        2,
        2,
        'peak_usage',
        DATE '2024-11-13',
        DATE '2024-12-13',
        749.000,
        'kWh',
        'This billing period recorded the customer''s highest observed consumption in the sample data.',
        0.900
    ),
    (
        3,
        1,
        3,
        'efficiency_recommendation',
        DATE '2023-12-21',
        DATE '2024-01-20',
        NULL,
        NULL,
        'Review heating usage and thermostat schedules because winter electricity consumption increased.',
        0.820
    );

-- Advance identity sequences so future inserts without explicit IDs continue correctly.
SELECT setval(
    pg_get_serial_sequence('customers', 'customer_id'),
    (SELECT MAX(customer_id) FROM customers)
);

SELECT setval(
    pg_get_serial_sequence('utility_bills', 'bill_id'),
    (SELECT MAX(bill_id) FROM utility_bills)
);

SELECT setval(
    pg_get_serial_sequence('consumption_readings', 'reading_id'),
    (SELECT MAX(reading_id) FROM consumption_readings)
);

SELECT setval(
    pg_get_serial_sequence('energy_insights', 'insight_id'),
    (SELECT MAX(insight_id) FROM energy_insights)
);

COMMIT;
