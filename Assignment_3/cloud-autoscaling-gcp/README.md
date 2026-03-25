# 🚀 Cloud Autoscaling using Google Cloud (CPU-Based)

## 📌 Overview

This project demonstrates a simple **CPU-based autoscaling system** using **Google Cloud Platform (GCP)** and a Bash script.

The system continuously monitors CPU usage of a VM.
When CPU usage exceeds a predefined threshold, a **new virtual machine is automatically created**.

---

## ⚙️ Technologies Used

* Google Cloud Platform (GCP)
* Compute Engine
* gcloud CLI
* Bash Scripting
* Linux (Ubuntu)

---

## 🧠 Working Principle

1. The script continuously monitors CPU usage using the `top` command.
2. CPU usage is calculated dynamically.
3. If CPU usage exceeds the threshold (e.g., 75%):

   * A new VM instance is created using `gcloud compute instances create`.
4. The script prevents infinite VM creation using a control flag.

---

## 📂 Project Structure

```
VCC_Assignments_Project/
│── monitor.sh        # Main autoscaling script
│── README.md         # Documentation
│── .gitignore        # Ignore sensitive files
```

---

## 📝 Script Explanation

### CPU Monitoring Logic

```bash
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
```

* `top -bn1` → Runs system monitor once
* `grep "Cpu(s)"` → Extract CPU line
* `$8` → Idle CPU percentage
* `100 - idle` → Actual CPU usage

---

### Autoscaling Condition

```bash
if [ "$CPU_INT" -gt "$THRESHOLD" ] && [ "$VM_CREATED" = false ];
```

* Checks if CPU usage exceeds threshold
* Ensures only **one VM is created**

---

## ▶️ How to Run

### Step 1: Make script executable

```bash
chmod +x monitor.sh
```

### Step 2: Run script

```bash
./monitor.sh
```

---

## 🧪 Testing Autoscaling

To simulate high CPU usage:

```bash
yes > /dev/null &
```

Run multiple times to increase load.

---

## ☁️ VM Creation Command

```bash
gcloud compute instances create autoscale-vm-$(date +%s) \
    --zone=asia-south1-c \
    --machine-type=e2-medium \
    --image-family=debian-11 \
    --image-project=debian-cloud
```

---

## 🔐 IAM Roles Required

The service account must have:

* Compute Admin
* Service Account User

---

## ⚠️ Important Notes

* Avoid running the script continuously without limits (can create many VMs)
* Always stop unused VMs to avoid billing charges
* Do NOT upload `.json` keys to GitHub

---

## 📸 Expected Output

* CPU usage printed continuously
* When threshold exceeds:

  * New VM is created
  * Instance appears in GCP Console

---

## 🎯 Conclusion

This project demonstrates a basic implementation of **autoscaling using CPU monitoring**, which is a fundamental concept in cloud computing and distributed systems.

---

## 👨‍💻 Author

**Aman Saini**
