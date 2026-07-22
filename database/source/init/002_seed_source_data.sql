USE customer_sales_source;

INSERT INTO customers (
    customer_code,
    customer_name,
    email,
    phone
)
VALUES
    (
        'CLI-001',
        'Distribuidora Central',
        'compras@central.test',
        '5551001001'
    ),
    (
        'CLI-002',
        'Comercializadora del Norte',
        'ventas@norte.test',
        '5551001002'
    ),
    (
        'CLI-003',
        'Tienda La Estrella',
        'administracion@estrella.test',
        '5551001003'
    );

INSERT INTO products (
    product_code,
    product_name,
    category_name,
    unit_price
)
VALUES
    (
        'PROD-001',
        'Dispensador de jabón',
        'Hogar',
        150.00
    ),
    (
        'PROD-002',
        'Organizador multiusos',
        'Organización',
        220.00
    ),
    (
        'PROD-003',
        'Set de recipientes',
        'Cocina',
        300.00
    );

INSERT INTO sales (
    customer_id,
    order_number,
    order_date,
    sales_channel,
    status,
    order_total
)
VALUES
    (
        1,
        'ORD-0001',
        '2026-07-01 10:00:00',
        'wholesale',
        'completed',
        520.00
    ),
    (
        1,
        'ORD-0002',
        '2026-07-10 12:30:00',
        'wholesale',
        'completed',
        600.00
    ),
    (
        2,
        'ORD-0003',
        '2026-07-15 15:00:00',
        'online',
        'completed',
        440.00
    );

INSERT INTO sale_details (
    sale_id,
    product_id,
    quantity,
    unit_price,
    line_total
)
VALUES
    (1, 1, 2, 150.00, 300.00),
    (1, 2, 1, 220.00, 220.00),
    (2, 3, 2, 300.00, 600.00),
    (3, 2, 2, 220.00, 440.00);