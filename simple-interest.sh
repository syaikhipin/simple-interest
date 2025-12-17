#!/bin/bash

# Simple Interest Calculator
# This script calculates simple interest based on principal, rate, and time

echo "Simple Interest Calculator"
echo "-------------------------"

# Function to validate if input is a number
is_number() {
    local num=$1
    local regex='^[0-9]+([.][0-9]+)?$'
    if [[ $num =~ $regex ]]; then
        return 0
    else
        return 1
    fi
}

# Get principal amount
while true; do
    read -p "Enter principal amount: " principal
    if is_number "$principal" && [ "$principal" -gt 0 ]; then
        break
    else
        echo "Error: Please enter a valid positive number for principal."
    fi
done

# Get rate of interest
while true; do
    read -p "Enter rate of interest (% per annum): " rate
    if is_number "$rate" && [ "$rate" -gt 0 ]; then
        break
    else
        echo "Error: Please enter a valid positive number for rate of interest."
    fi
done

# Get time period
while true; do
    read -p "Enter time period (in years): " time
    if is_number "$time" && [ "$time" -gt 0 ]; then
        break
    else
        echo "Error: Please enter a valid positive number for time period."
    fi
done

# Calculate simple interest
interest=$(echo "scale=2; $principal * $rate * $time / 100" | bc)

# Calculate total amount
total=$(echo "scale=2; $principal + $interest" | bc)

# Display results
echo ""
echo "Calculation Results:"
echo "-------------------"
echo "Principal Amount: $principal"
echo "Rate of Interest: $rate% per annum"
echo "Time Period: $time years"
echo "Simple Interest: $interest"
echo "Total Amount: $total"
echo ""
echo "Formula used: Simple Interest = (Principal × Rate × Time) / 100"
