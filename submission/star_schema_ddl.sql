
CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.dim_customer` (
    customer_key INT64 NOT NULL,
    customer_id INT64 NOT NULL,
    customer_name STRING,
    customer_email STRING,
    customer_phone STRING,
    customer_city STRING,
    customer_state STRING,
    customer_zip STRING,
    loyalty_tier STRING,
    signup_date DATE,
    effective_date TIMESTAMP NOT NULL,
    expiration_date TIMESTAMP NOT NULL,
    is_current BOOL NOT NULL,

    PRIMARY KEY (customer_key) NOT ENFORCED
);



CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.dim_restaurant` (
    restaurant_key INT64 NOT NULL,
    restaurant_id INT64 NOT NULL,
    restaurant_name STRING,
    cuisine_type STRING,
    restaurant_city STRING,
    restaurant_state STRING,
    restaurant_zip STRING,
    commission_rate NUMERIC(5,4),
    is_active BOOL,

    PRIMARY KEY (restaurant_key) NOT ENFORCED
);



CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.dim_menu_item` (
    menu_item_key INT64 NOT NULL,
    item_id INT64 NOT NULL,
    restaurant_id INT64,
    item_name STRING,
    item_category STRING,
    base_price NUMERIC(10,2),

    PRIMARY KEY (menu_item_key) NOT ENFORCED
);



CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.dim_driver` (
    driver_key INT64 NOT NULL,
    driver_id INT64 NOT NULL,
    driver_name STRING,
    vehicle_type STRING,
    region STRING,
    hire_date DATE,
    driver_status STRING,

    PRIMARY KEY (driver_key) NOT ENFORCED
);



CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.dim_date` (
    date_key INT64 NOT NULL,
    full_date DATE NOT NULL,
    day_of_week STRING,
    day_of_month INT64,
    month_number INT64,
    month_name STRING,
    quarter INT64,
    year INT64,

    PRIMARY KEY (date_key) NOT ENFORCED
);



CREATE TABLE IF NOT EXISTS
    `aly6600-509417.retail.fct_order_line` (
    order_line_key INT64 NOT NULL,
    order_id INT64 NOT NULL,
    customer_key INT64 NOT NULL,
    restaurant_key INT64 NOT NULL,
    menu_item_key INT64 NOT NULL,
    driver_key INT64,
    date_key INT64 NOT NULL,
    order_datetime TIMESTAMP,
    order_status STRING,
    payment_method STRING,
    quantity INT64,
    unit_price NUMERIC(10,2),
    line_total NUMERIC(12,2),
    discount NUMERIC(12,2),
    tip NUMERIC(18,6),
    net_revenue NUMERIC(12,2),

    PRIMARY KEY (order_line_key) NOT ENFORCED,

    FOREIGN KEY (customer_key)
        REFERENCES
        `aly6600-509417.retail.dim_customer`
        (customer_key) NOT ENFORCED,

    FOREIGN KEY (restaurant_key)
        REFERENCES
        `aly6600-509417.retail.dim_restaurant`
        (restaurant_key) NOT ENFORCED,

    FOREIGN KEY (menu_item_key)
        REFERENCES
        `aly6600-509417.retail.dim_menu_item`
        (menu_item_key) NOT ENFORCED,

    FOREIGN KEY (driver_key)
        REFERENCES
        `aly6600-509417.retail.dim_driver`
        (driver_key) NOT ENFORCED,

    FOREIGN KEY (date_key)
        REFERENCES
        `aly6600-509417.retail.dim_date`
        (date_key) NOT ENFORCED
);
