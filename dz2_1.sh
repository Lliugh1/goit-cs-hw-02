#!/bin/bash

sites=(
    https://google.com
    https://facebook.com
    https://twitter.com
    https://twi.com
    )

logs="website_status.log"

> "website_status.log"


for item in "${sites[@]}"; do
    status=$(curl -o /dev/null -s -L -w "%{http_code}" "$item")

    if [ "$status" -eq 200 ]; then
        echo "[$item] is UP" | tee -a "$logs"
    else
        echo "[$item] is DOWN" | tee -a "$logs"
    fi
done
echo "Test completed"
echo "Results saved to: $logs"


