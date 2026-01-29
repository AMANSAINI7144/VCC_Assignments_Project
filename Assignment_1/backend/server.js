const express = require("express");
const mysql = require("mysql");
const cors = require("cors");

const app = express();
app.use(cors());

const db = mysql.createConnection({
    host: "192.168.50.30",   // VM3 Database IP
    user: "micro",
    password: "pass123",
    database: "microdb"
});

db.connect(err => {
    if (err) throw err;
    console.log("DB Connected Successfully");
});

app.get("/data", (req, res) => {
    res.send("Microservice working across VMs!");
});

app.listen(3000, "0.0.0.0", () => {
    console.log("Backend running on port 3000");
});
