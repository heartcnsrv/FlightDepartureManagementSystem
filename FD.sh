#!/bin/bash
# Flight Departure Management System

# By: Conserva, Heart Bhea J.
# By: Delos Santos, Eryle B.
# By: Ferrer, Jhon Michael
# By: Geronimo, John Rey
# By: Torres, Kate
# Class Code: 9351
# Schedule: 1:30 - 3:00PM LAB WS

# By: FERRER
addFlight() {
    echo "======================="
    echo "	Add Flight	 "
    echo "======================="
    echo

    # Read inputs with error checking
    while true; do
        echo -n "Enter Flight Number/Code: "; read flightCode
        if [[ -z "$flightCode" ]]; then
            echo "Flight Number/Code cannot be empty. Please enter a valid code."
        else
            break
        fi
    done

    echo -n "Enter From Airline: "; read fromAirline
    echo -n "Enter To Airline: "; read toAirline
    echo -n "Enter Destination: "; read destination
    echo -n "Enter Aircraft Type Code: "; read aircraftTypeCode
    echo -n "Enter Aircraft Model: "; read aircraftModel
    echo -n "Enter Status: "; read status

    # Check if flight code already exists
    if grep -q "$flightCode" "DatasetFD.txt"; then
        echo "Error: Flight with code '$flightCode' already exists. Please enter a different code."
        read -p "Press any key to return to the main menu..."
        return
    fi

    # Append the new flight record to the dataset
    echo "$(date +'%Y-%m-%d %H:%M:%S'),$flightCode,$destination,$toAirline,$fromAirline,$aircraftTypeCode,$aircraftModel,$status" >> "DatasetFD.txt"
    echo "Flight added successfully!"
    echo
    read -p "Press any key to return to the main menu..."
}

# By: CONSERVA
searchFlight() {
    echo "======================="
    echo "	Search Flight	 "
    echo "======================="
    echo
    echo "What would you like to search by?"
    echo "[1] Flight Number/Code"
    echo "[2] Destination (To)"
    echo "[3] To Airline"
    echo "[4] From Airline"
    echo "[5] Aircraft Type Code"
    echo "[6] Aircraft Model"
    echo "[7] Status"
    echo -n "Choose an option: "; read searchOption
    echo

    case $searchOption in
        1)
            echo -n "Enter Flight Number/Code to search: "
            read flight
            result=$(grep -i "$flight" DatasetFD.txt)
            ;;
        2)
            echo -n "Enter Destination (To) to search: "
            read destination
            result=$(grep -i "$destination" DatasetFD.txt)
            ;;
        3)
            echo -n "Enter To Airline to search: "
            read toAirline
            result=$(grep -i "$toAirline" DatasetFD.txt)
            ;;
        4)
            echo -n "Enter From Airline to search: "
            read fromAirline
            result=$(grep -i "$fromAirline" DatasetFD.txt)
            ;;
        5)
            echo -n "Enter Aircraft Type Code to search: "
            read aircraftCode
            result=$(grep -i "$aircraftCode" DatasetFD.txt)
            ;;
        6)
            echo -n "Enter Aircraft Model to search: "
            read aircraftModel
            result=$(grep -i "$aircraftModel" DatasetFD.txt)
            ;;
        7)
            echo -n "Enter Status to search: "
            read status
            result=$(grep -i "$status" DatasetFD.txt)
            ;;
        *)
            echo "Invalid option."
            return
            ;;
    esac

    if [[ -n $result ]]; then
        echo "Search Results: $result"
    else
        echo "No matching flight found."
    fi
    echo
    read -p "Press any key to return to the main menu..."
}

# By: GERONIMO
editFlight() {
    echo "======================="
    echo "	Edit Flight	 "
    echo "======================="
    echo
    echo -n "Enter Flight Number/Code to edit: "
    read flightCode

    # Check if flight code exists
    if ! grep -q "$flightCode" "DatasetFD.txt"; then
        echo "Error: Flight with code '$flightCode' does not exist."
        read -p "Press any key to return to the main menu..."
        return
    fi 

    echo "What would you like to edit?"
    echo "[1] From Airline"
    echo "[2] To Airline"
    echo "[3] Destination"
    echo "[4] Aircraft Type Code"
    echo "[5] Aircraft Model"
    echo "[6] Status"
    echo -n "Choose an option: "; read editOption
    echo

    case $editOption in
        1)
            echo -n "Enter new From Airline: "
            read newFromAirline
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newFromAirline\2/" DatasetFD.txt
            ;;
        2)
            echo -n "Enter new To Airline: "
            read newToAirline
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newToAirline\2/" DatasetFD.txt
            ;;
        3)
            echo -n "Enter new Destination: "
            read newDestination
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newDestination\2/" DatasetFD.txt
            ;;
        4)
            echo -n "Enter new Aircraft Type Code: "
            read newAircraftTypeCode
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newAircraftTypeCode\2/" DatasetFD.txt
            ;;
        5)
            echo -n "Enter new Aircraft Model: "
            read newAircraftModel
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newAircraftModel\2/" DatasetFD.txt
            ;;
        6)
            echo -n "Enter new Status: "
            read newStatus
            sed -i "s/^\(.*,$flightCode,\).*\(,$.*\)/\1$newStatus\2/" DatasetFD.txt
            ;;
        *)
            echo "Invalid option."
            return
            ;;
    esac

    echo "Flight '$flightCode' updated successfully!"
    echo
    read -p "Press any key to return to the main menu..."
}

# By: TORRES
deleteFlight() {
    echo "======================="
    echo "	Delete Flight	 "
    echo "======================="
    echo
    echo -n "Enter Flight Number/Code to delete: "
    read flightCode

    # Check if the flight exists before trying to delete
    if ! grep -q "$flightCode" DatasetFD.txt; then
        echo "Error: Flight with code '$flightCode' does not exist."
        read -p "Press any key to return to the main menu..."
        return
    fi

    # Display the flight information to confirm deletion
    flightInfo=$(grep "$flightCode" DatasetFD.txt)
    echo "You are about to delete the following flight:"
    echo "$flightInfo"
    echo -n "Are you sure you want to delete this flight? (y/n): "
    read confirm

    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        # Delete the flight record
        sed -i "/$flightCode/d" DatasetFD.txt
        echo "Flight '$flightCode' deleted successfully!"
    else
        echo "Deletion canceled."
    fi
    
    echo
    read -p "Press any key to return to the main menu..."
}

# By: DELOS SANTOS, FERRER
displayFlight() {
    echo "======================="
    echo "	Display Flight	 "
    echo "======================="
    echo "[1] Display Flight Status"
    echo "[2] Display List of Flights"
    echo "[3] Display Scheduled Flights"
    echo "[4] Display Estimated Flights"
    echo -n "Choose an option: "; read option

    case $option in
        1)
	    echo
            echo "Display Flight Status"
            echo -n "Enter Flight Number: "; read flight
            echo "Displaying status for Flight $flight..."
            grep -i "$flight" DatasetFD.txt
            ;;
        2)
	    echo
            echo "Displaying list of all flights..."
            printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
            "TIME" "FLIGHT" "TO" "TO AIRLINE" "FROM AIRLINE" "CODE" "MODEL" "STATUS"
            echo "---------------------------------------------------------------------------------------------------------------------------------------------------------------------------"

            while IFS=',' read -r time flight_number to to_airline from_airline aircraft_type_code aircraft_model status; do
                printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
                "$time" "$flight_number" "$to" "$to_airline" "$from_airline" "$aircraft_type_code" "$aircraft_model" "$status"
            done < DatasetFD.txt
            ;;
        3)
	    echo
            echo "Displaying all scheduled flights..."
            printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
            "TIME" "FLIGHT" "TO" "TO AIRLINE" "FROM AIRLINE" "CODE" "MODEL" "STATUS"
            echo "---------------------------------------------------------------------------------------------------------------------------------------------------------------------------"

            grep -i "scheduled" DatasetFD.txt | while IFS=',' read -r time flight_number to to_airline from_airline aircraft_type_code aircraft_model status; do
		printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
                "$time" "$flight_number" "$to" "$to_airline" "$from_airline" "$aircraft_type_code" "$aircraft_model" "$status"
            done
            ;;
        4)
	    echo
            echo "Displaying all estimated flights..."
	    printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
            "TIME" "FLIGHT" "TO" "TO AIRLINE" "FROM AIRLINE" "CODE" "MODEL" "STATUS"
            echo "---------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
                           
            grep -i "estimated" DatasetFD.txt | while IFS=',' read -r time flight_number to to_airline from_airline aircraft_type_code aircraft_model status; do
		printf "%-11s | %-10s | %-20s | %-40s | %-40s | %-10s | %-10s | %-30s\n" \
                "$time" "$flight_number" "$to" "$to_airline" "$from_airline" "$aircraft_type_code" "$aircraft_model" "$status"
            done
            ;;
        *)
	    echo
            echo "Invalid option. Please choose a valid option from the menu."
            ;;
    esac

    read -p "Press any key to return to the main menu."
}

# By: CONSERVA
sortFlight() {
    echo "======================="
    echo "	Sort Flight	 "
    echo "======================="
    echo
    echo "[1] Sort Flight by Time"
    echo "[2] Sort Flight by Flight"
    echo "[3] Sort Flight by To Country"
    echo "[4] Sort Flight by To Airline"
    echo "[5] Sort Flight by From Airline"
    echo "[6] Sort Flight by Aircraft Type Code"
    echo "[7] Sort Flight by Aircraft Model"
    echo "[8] Sort Flight by Status"
    echo -n "Choose an Option: "; read option
    echo

    case $option in
        1) echo "Flights sorted by Time:"; sort -t, -k1 DatasetFD.txt ;;
        2) echo "Flights sorted by Flight:"; sort -t, -k2 DatasetFD.txt ;;
        3) echo "Flights sorted by To:"; sort -t, -k3 DatasetFD.txt ;;
        4) echo "Flights sorted by To Airline:"; sort -t, -k4 DatasetFD.txt ;;
        5) echo "Flights sorted by From Airline:"; sort -t, -k5 DatasetFD.txt ;;
        6) echo "Flights sorted by Aircraft Type Code:"; sort -t, -k6 DatasetFD.txt ;;
        7) echo "Flights sorted by Aircraft Model:"; sort -t, -k7 DatasetFD.txt ;;
        8) echo "Flights sorted by Status:"; sort -t, -k8 DatasetFD.txt ;;
        *) echo "Invalid option." ;;
    esac
    echo
    read -p "Press any key to return to the main menu..."
}

# Main menu loop
while true; do
    clear
    echo "==== Flight Departure Management System ===="
    echo
    echo "[1] Add Flight"
    echo "[2] Search Flight"
    echo "[3] Edit Flight"
    echo "[4] Delete Flight"
    echo "[5] Sort Flight"
    echo "[6] Display Flight"
    echo "[7] Exit"
    echo -n "Choose an option: "; read choice
    echo

    case $choice in
        1) addFlight ;;
        2) searchFlight ;;
        3) editFlight ;;
        4) deleteFlight ;;
        5) sortFlight ;;
        6) displayFlight ;; 
        7) exit 0 ;;
        *) echo "Invalid option. Please try again." ;;
    esac
done