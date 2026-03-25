#!/bin/bash

# ================================
# CPU Threshold
# ================================
THRESHOLD=75

# Prevent multiple VM creation
VM_CREATED=false

echo "Starting CPU Monitoring..."

while true
do
    # Get CPU usage
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
    CPU_INT=${CPU_USAGE%.*}

    echo "CPU Usage: $CPU_USAGE%"

    # Check threshold
    if [ "$CPU_INT" -gt "$THRESHOLD" ] && [ "$VM_CREATED" = false ]; then
        echo "CPU Exceeded Threshold. Launching new VM..."

        gcloud compute instances create autoscale-vm-$(date +%s) \
            --zone=asia-south1-c \
            --machine-type=e2-medium \
            --image-family=debian-11 \
            --image-project=debian-cloud

        VM_CREATED=true
    fi

    sleep 2
done