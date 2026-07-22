USE customer_features_dw;

CREATE TABLE IF NOT EXISTS dw_customer_features (
    customer_id BIGINT UNSIGNED NOT NULL,

    customer_code VARCHAR(50) NULL,
    customer_name VARCHAR(150) NULL,
    email VARCHAR(150) NULL,
    phone VARCHAR(30) NULL,

    first_purchase_at DATETIME NULL,
    last_purchase_at DATETIME NULL,

    days_since_last_purchase INT UNSIGNED NULL,

    total_orders INT UNSIGNED NOT NULL DEFAULT 0,
    total_products INT UNSIGNED NOT NULL DEFAULT 0,
    total_units DECIMAL(14, 2) NOT NULL DEFAULT 0,

    total_spent DECIMAL(16, 2) NOT NULL DEFAULT 0,
    average_ticket DECIMAL(16, 2) NOT NULL DEFAULT 0,

    favorite_category VARCHAR(100) NULL,
    preferred_sales_channel VARCHAR(50) NULL,

    customer_status VARCHAR(50) NULL,

    source_updated_at DATETIME NULL,
    calculated_at DATETIME NOT NULL,

    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (customer_id),

    INDEX idx_customer_status (customer_status),
    INDEX idx_last_purchase_at (last_purchase_at),
    INDEX idx_source_updated_at (source_updated_at)
);

CREATE TABLE IF NOT EXISTS etl_control (
    pipeline_name VARCHAR(150) NOT NULL,

    last_processed_at DATETIME NULL,
    last_execution_id CHAR(36) NULL,

    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (pipeline_name)
);

CREATE TABLE IF NOT EXISTS etl_executions (
    execution_id CHAR(36) NOT NULL,
    pipeline_name VARCHAR(150) NOT NULL,

    status ENUM(
        'running',
        'success',
        'failed',
        'skipped'
    ) NOT NULL,

    started_at DATETIME NOT NULL,
    finished_at DATETIME NULL,

    extracted_rows INT UNSIGNED NOT NULL DEFAULT 0,
    transformed_rows INT UNSIGNED NOT NULL DEFAULT 0,
    inserted_rows INT UNSIGNED NOT NULL DEFAULT 0,
    updated_rows INT UNSIGNED NOT NULL DEFAULT 0,

    watermark_start DATETIME NULL,
    watermark_end DATETIME NULL,

    error_message TEXT NULL,

    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (execution_id),

    INDEX idx_etl_pipeline_status (
        pipeline_name,
        status
    ),

    INDEX idx_etl_started_at (started_at)
);

INSERT INTO etl_control (
    pipeline_name,
    last_processed_at
)
VALUES (
    'customer_features_etl',
    '2000-01-01 00:00:00'
)
ON DUPLICATE KEY UPDATE
    pipeline_name = VALUES(pipeline_name);