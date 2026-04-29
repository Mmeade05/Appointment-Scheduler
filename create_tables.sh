#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"

# Create customers table
$PSQL "CREATE TABLE customers(
customer_id SERIAL PRIMARY KEY,
phone VARCHAR(20) UNIQUE, 
name VARCHAR(40)
);"

# Create services table
$PSQL "CREATE TABLE services(
service_id SERIAL PRIMARY KEY,
name VARCHAR(30)
);"

# Create appointments table
$PSQL "CREATE TABLE appointments(
appointment_id SERIAL PRIMARY KEY,
customer_id INT,
service_id INT, 
time VARCHAR(20)
);"
$PSQL "ALTER TABLE appointments ADD FOREIGN KEY(customer_id) REFERENCES customers(customer_id);"
$PSQL "ALTER TABLE appointments ADD FOREIGN KEY(service_id) REFERENCES services(service_id);"

# Insert service rows
$PSQL "INSERT INTO services (name) VALUES ('Cut');"
$PSQL "INSERT INTO services (name) VALUES ('Color');"
$PSQL "INSERT INTO services (name) VALUES ('Style');"