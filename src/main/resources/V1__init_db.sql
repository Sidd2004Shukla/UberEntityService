CREATE TABLE booking
(
    id             BIGINT AUTO_INCREMENT NOT NULL,
    created_at     datetime(6)           NOT NULL,
    updated_at     datetime(6)           NOT NULL,
    booking_status ENUM('SCHEDULED',
    'Canceled',
    'CAR_ARRIVED',
    'ASSINGING_DRIVER',
    'IN_RIDE',
    'COMPLETED'
) NULL,
    distance       datetime NULL,
    driver_id      BIGINT NULL,
    passenger_id   BIGINT NULL,
    CONSTRAINT pk_booking PRIMARY KEY (id)
);

CREATE TABLE driver
(
    id             BIGINT AUTO_INCREMENT NOT NULL,
    created_at     datetime(6)           NOT NULL,
    updated_at     datetime(6)           NOT NULL,
    name           VARCHAR(255) NOT NULL,
    license_number VARCHAR(255) NOT NULL,
    aadhar_card    VARCHAR(255) NULL,
    phone_number   VARCHAR(255) NOT NULL,
    CONSTRAINT pk_driver PRIMARY KEY (id)
);

CREATE TABLE passenger
(
    id           BIGINT AUTO_INCREMENT NOT NULL,
    created_at   datetime(6)           NOT NULL,
    updated_at   datetime(6)           NOT NULL,
    name         VARCHAR(255) NOT NULL,
    email        VARCHAR(255) NOT NULL,
    password     VARCHAR(255) NOT NULL,
    phone_number VARCHAR(255) NOT NULL,
    CONSTRAINT pk_passenger PRIMARY KEY (id)
);

ALTER TABLE driver
    ADD CONSTRAINT uc_driver_licensenumber UNIQUE (license_number);

ALTER TABLE booking
    ADD CONSTRAINT FK_BOOKING_ON_DRIVER FOREIGN KEY (driver_id) REFERENCES driver (id);

ALTER TABLE booking
    ADD CONSTRAINT FK_BOOKING_ON_PASSENGER FOREIGN KEY (passenger_id) REFERENCES passenger (id);