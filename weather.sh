#!/bin/bash

# Support List:
# ICAO Code: "WADS" , "RJEC" and Etc.
# Location: "Kuala_Lumpur" , "Tokyo" And Etc.

# Example Usage:
# ./weather.sh WADS
# ./weather.sh Kuala_Lumpur

DEFAULT=$(timedatectl show -p Timezone --value | awk -F'/' '{print $2}')
LOCATION="${1:-$DEFAULT}"

if ping -c 1 -W 1 wttr.in &> /dev/null; then
    curl -s "wttr.in/${LOCATION}?format=1" | sed 's/[^0-9+°C-]//g'
else
    echo "N/A"
fi
