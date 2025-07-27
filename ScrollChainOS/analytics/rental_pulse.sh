#!/bin/bash
echo "📈 Rental Pulse Activated"
echo "$(date), Bot: $1, Duration: $2 hrs, Industry: $3" >> analytics/rental.csv
