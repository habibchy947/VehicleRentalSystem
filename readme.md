# Vehicle Rental System – Database Design & SQL Queries

## 📌 Project Overview
This project implements a simplified **Vehicle Rental System** using relational database concepts.  
It demonstrates proper database design, ERD relationships, and SQL queries to manage users, vehicles, and bookings.

The system follows real-world business logic such as vehicle availability, booking history, and user-vehicle relationships.

## 🗂️ Database Schema

### 1️⃣ Users Table
Stores information about system users.

**Columns:**
- `user_id` (Primary Key)
- `name`
- `email` (Unique)
- `phone`
- `role` (Admin / Customer)

---

### 2️⃣ Vehicles Table
Stores vehicle details available for rental.

**Columns:**
- `vehicle_id` (Primary Key)
- `name`
- `type` (car / bike / truck)
- `model`
- `registration_number` (Unique)
- `rental_price`
- `status` (available / rented / maintenance)

---

### 3️⃣ Bookings Table
Stores booking information.

**Columns:**
- `booking_id` (Primary Key)
- `user_id` (Foreign Key → Users)
- `vehicle_id` (Foreign Key → Vehicles)
- `start_date`
- `end_date`
- `status` (pending / confirmed / completed / cancelled)
- `total_cost`


## 🔗 ERD Relationships
- One User → Many Bookings  
- One Vehicle → Many Bookings  
- Each Booking is linked to exactly one User and one Vehicle  


## 📄 Explanation of `queries.sql` (With Solutions)

The `queries.sql` file contains all required SQL queries for the Vehicle Rental System.  
Each query is explained below along with its corresponding SQL solution.

---

### 🔹 Query 1: INNER JOIN  
**Requirement:** Retrieve booking information along with customer name and vehicle name.

**Explanation:**  
This query retrieves booking details by joining the `bookings`, `users`, and `vehicles` tables.  
The `INNER JOIN` ensures that only records with matching user and vehicle data are returned.

**SQL Solution:**
```sql
select booking_id, u.name as customer_name, v.name as vehicle_name, start_date, end_date, b.status  
from bookings as b 
inner join users as u on b.user_id = u.user_id
inner join vehicles as v on b.vehicle_id = v.vehicle_id;
```

### 🔹 Query 2: NOT EXISTS  
**Requirement:** Find all vehicles that have never been booked.

**Explanation:**  
This query uses `NOT EXISTS` to check whether a vehicle has any booking records.  
Vehicles with no bookings are returned.

**SQL Solution:**
```sql
select * 
from vehicles as v 
where not exists (
  select * 
  from bookings as b 
  where v.vehicle_id = b.vehicle_id
);
```

---

### 🔹 Query 3: WHERE 
**Requirement:** Retrieve all available vehicles of a specific type (e.g. cars).

**Explanation:**  
The `WHERE` clause filters records based on vehicle availability status and vehicle type.

**SQL Solution:**
```sql
select * from vehicles as v where v.status = 'available' and v.type = 'car';
```
---

### 🔹 Query 4: GROUP BY and HAVING 
**Requirement:** Find vehicles that have more than 2 bookings.

**Explanation:**  
This query groups booking records by vehicle and counts total bookings.
The HAVING clause filters only vehicles with more than 2 bookings.

**SQL Solution:**
```sql
select v.name as vehicle_name, count(*) as total_bookings from bookings as b 
  inner join vehicles as v on b.vehicle_id = v.vehicle_id 
  group by v.vehicle_id having count(*) > 2;
```
---
## 📁 Project Files
- `queries.sql` → All SQL queries with solutions
- ERD Link → https://drawsql.app/teams/vehiclerentalsystem/diagrams/vehiclerentalsystem-2
- Viva Video Link → https://drive.google.com/file/d/1ZEQIsqx_KS2s8n7YepMZ3C7RbmEe-rkk/view?usp=sharing


