# Microservice Application (VirtualBox Deployment)

## Architecture

VM1 → Frontend (Apache Web Server)  
VM2 → Backend API (Node.js Express)  
VM3 → Database Server (MySQL)

## Services

- Frontend: HTML website hosted on Apache
- Backend: Node.js API server
- Database: MySQL storing application data

## How to Run Backend

cd backend
npm install
node server.js




API endpoint:
http://<backend-ip>:3000/data


## Frontend

Place `index.html` inside Apache web root:
/var/www/html/



Access website via:
http://<frontend-ip>