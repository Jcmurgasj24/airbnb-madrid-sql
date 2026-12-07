-- Esquema relacional para el análisis del mercado de alojamientos de Madrid.
-- Requiere MySQL 8.0 o posterior.

CREATE DATABASE IF NOT EXISTS airbnb_madrid CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SHOW DATABASES;
USE airbnb_madrid;

-- Rebuild the schema: this removes existing table data.
DROP TABLE IF EXISTS calendar;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS listings;
DROP TABLE IF EXISTS hosts;

CREATE TABLE hosts (
    host_id              BIGINT PRIMARY KEY,
    host_since           DATE NULL,
    host_is_superhost    TINYINT(1) NULL,
    host_listings_count  INT NULL
) ENGINE=InnoDB;

CREATE TABLE listings (
    id                              BIGINT PRIMARY KEY,
    host_id                         BIGINT NOT NULL,
    neighbourhood_cleansed          VARCHAR(100),
    neighbourhood_group_cleansed    VARCHAR(100),
    latitude                        DECIMAL(9,6),
    longitude                       DECIMAL(9,6),
    property_type                   VARCHAR(100),
    room_type                       VARCHAR(50),
    accommodates                    INT,
    bathrooms                       DECIMAL(4,1),
    bedrooms                        DECIMAL(4,1),
    beds                            DECIMAL(4,1),
    price                           DECIMAL(8,2) NOT NULL,
    minimum_nights                  INT,
    availability_365                INT,
    number_of_reviews               INT,
    review_scores_rating            DECIMAL(3,2),
    reviews_per_month               DECIMAL(6,2),
    calculated_host_listings_count  INT,
    instant_bookable                TINYINT(1),
    CONSTRAINT fk_listings_host FOREIGN KEY (host_id) REFERENCES hosts(host_id),
    INDEX idx_barrio (neighbourhood_cleansed),
    INDEX idx_room_type (room_type)
) ENGINE=InnoDB;

CREATE TABLE calendar (
    listing_id      BIGINT NOT NULL,
    `date`          DATE NOT NULL,
    available       TINYINT(1) NOT NULL,
    minimum_nights  INT,
    maximum_nights  INT,
    PRIMARY KEY (listing_id, `date`),
    CONSTRAINT fk_calendar_listing FOREIGN KEY (listing_id) REFERENCES listings(id),
    INDEX idx_calendar_date (`date`)
) ENGINE=InnoDB;

CREATE TABLE reviews (
    id           BIGINT PRIMARY KEY,
    listing_id   BIGINT NOT NULL,
    `date`       DATE NOT NULL,
    reviewer_id  BIGINT,
    CONSTRAINT fk_reviews_listing FOREIGN KEY (listing_id) REFERENCES listings(id),
    INDEX idx_reviews_date (`date`)
) ENGINE=InnoDB;
