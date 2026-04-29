#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"
# Salon appointment scheduler
echo -e "\n~~~~ Michael's Salon ~~~~"

# Main menu function
MAIN_MENU(){
  if [[ $1 ]]; then
  echo -e "\n$1"
  fi
  # Call services from DB
  echo -e "\nHow may I help you?"
  SERVICES=$($PSQL "SELECT service_id, name FROM services")
  echo "$SERVICES" | while read SERVICE_ID BAR SERVICE_NAME
  do
  echo "$SERVICE_ID) $SERVICE_NAME"
  done
  
  # User input case
  read SERVICE_ID_SELECTED
  case $SERVICE_ID_SELECTED in
  [1-3]) CUSTOMER_MENU ;;
  *) MAIN_MENU "Please select a valid option" ;;
  esac
}

# Customer Menu
CUSTOMER_MENU(){
  # Search by phone
  echo -e "\nPlease enter your phone number"
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  
  # if no customer found/Insert
  if [[ -z $CUSTOMER_NAME ]]; then
  echo -e "\nWhat is your name?"
  read CUSTOMER_NAME
  INSERT_CUSTOMER=$($PSQL "INSERT INTO customers (name, phone) VALUES ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
    if [[ $INSERT_CUSTOMER == "INSERT 0 1" ]]; then
      echo -e "\nThank you, $CUSTOMER_NAME"
      APPOINTMENT_MENU
    fi
  # else customer is fond
  else
    echo -e "\nWelcome back,$CUSTOMER_NAME."
    APPOINTMENT_MENU
  fi
}
# Appointment scheduler
APPOINTMENT_MENU(){
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  echo -e "\nWhat time would you like to schedule your$SERVICE_NAME, $CUSTOMER_NAME?"
  read SERVICE_TIME
# Insert appointment + confirmation message
  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
  if [[ $INSERT_APPOINTMENT == "INSERT 0 1" ]]; then
    echo -e "\nI have put you down for a$SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
  fi
}
MAIN_MENU