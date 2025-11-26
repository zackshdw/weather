#!/bin/bash

# Support List:
# ICAO Code: "WADS" "RJEC" and Etc.
# Location, "Kuala_Lumpur" "Tokyo" and Etc.

# Example Usage:
# ./weather.sh WADS
# ./weather.sh Kuala_Lumpur

DEFAULT=Kuala_Lumpur
LOCATION="${1:-$DEFAULT}"

if ping -c 1 -W 1 wttr.in &> /dev/null; then
    curl -s "wttr.in/${LOCATION}?format=1" | sed 's/[^0-9+°C-]//g'
else
    echo "N/A"
fi
