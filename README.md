# 🚖 OLA Data Analytics Project

A data analytics and business intelligence project focused on analyzing OLA ride-booking data to understand **ride volume, booking performance, vehicle-type performance, revenue, cancellations, and customer/driver ratings**.

The project combines **SQL analysis and Power BI dashboarding** to transform ride-booking data into business-focused insights.

---

## 📌 Project Overview

This project analyzes a dataset containing **150,000 OLA ride-booking records**.

The analysis focuses on:

- Overall booking performance
- Successful and unsuccessful rides
- Vehicle-type performance
- Booking value and revenue
- Payment methods
- Customer and driver cancellations
- Cancellation reasons
- Incomplete rides
- Ride distance
- Customer ratings
- Driver ratings
- Top customers

The project contains a **Power BI dashboard with five analytical sections**:

1. Overall
2. Vehicle Type
3. Revenue
4. Cancellation
5. Ratings

The goal is to provide a consolidated view of ride-booking operations and identify areas where business performance can be improved.

---

## 🎯 Project Objectives

The major objectives of this project are to:

- Analyze total ride-booking volume.
- Measure the successful booking rate.
- Understand the distribution of booking statuses.
- Compare performance across vehicle types.
- Analyze total booking value.
- Understand revenue by payment method.
- Identify high-value customers.
- Analyze customer and driver cancellations.
- Identify the major reasons for cancellations.
- Analyze incomplete rides and their reasons.
- Compare customer and driver ratings.
- Analyze average ride distance by vehicle type.
- Support operational and business decision-making.

---

## 📊 Dataset

### Dataset Name

`rideBookings.csv`

### Dataset Size

| Attribute | Value |
|---|---:|
| Rows | 150,000 |
| Columns | 21 |
| Date Range | January 2024 – September 2024 |
| Booking Statuses | 5 |
| Vehicle Types | 7 |

### Dataset Columns

| Column | Description |
|---|---|
| `Date` | Booking date |
| `Time` | Booking time |
| `Booking_ID` | Unique booking identifier |
| `Booking_Status` | Status of the booking |
| `Customer_ID` | Customer identifier |
| `Vehicle_Type` | Type of vehicle booked |
| `Pickup_Location` | Ride pickup location |
| `Drop_Location` | Ride destination |
| `Avg_VTAT` | Average vehicle arrival time |
| `Avg_CTAT` | Average customer arrival time |
| `Cancelled_Rides_by_Customer` | Customer cancellation indicator |
| `Reason_for_cancelling_by_Customer` | Reason for customer cancellation |
| `Cancelled_Rides_by_Driver` | Driver cancellation indicator |
| `Driver_Cancellation_Reason` | Reason for driver cancellation |
| `Incomplete_Rides` | Incomplete ride indicator |
| `Incomplete_Rides_Reason` | Reason for an incomplete ride |
| `Booking_Value` | Value of the booking |
| `Ride_Distance` | Distance travelled |
| `Driver_Ratings` | Rating given to the driver |
| `Customer_Rating` | Rating given by the customer |
| `Payment_Method` | Payment method used |

### Vehicle Types

- Auto
- Go Mini
- Go Sedan
- Bike
- Premier Sedan
- eBike
- Uber XL

### Booking Statuses

- Completed
- Cancelled by Driver
- Cancelled by Customer
- No Driver Found
- Incomplete

---

## 🛠️ Tools & Technologies

This project uses:

- **SQL / MySQL** — querying and business analysis
- **Power BI** — interactive dashboard and visualization
- **DAX / Power BI data modeling** — dashboard calculations and aggregations
- **CSV** — source dataset
- **PowerPoint / PDF** — project presentation and documentation

---

## 🧹 Data Cleaning & Preparation

The provided dataset contains missing values in fields that are not applicable to certain booking statuses.

For example:

- `Booking_Value` is populated for completed rides and applicable ride records.
- `Ride_Distance` is populated for applicable rides.
- Cancellation-reason fields are populated when a cancellation occurs.
- `Incomplete_Rides_Reason` is populated for incomplete rides.
- Rating fields are populated for applicable completed rides.
- `Payment_Method` is populated for applicable rides.

The dataset contains:

| Column | Non-null Records |
|---|---:|
| `Date` | 150,000 |
| `Time` | 150,000 |
| `Booking_ID` | 150,000 |
| `Booking_Status` | 150,000 |
| `Customer_ID` | 150,000 |
| `Vehicle_Type` | 150,000 |
| `Pickup_Location` | 150,000 |
| `Drop_Location` | 150,000 |
| `Avg_VTAT` | 139,500 |
| `Avg_CTAT` | 102,000 |
| `Booking_Value` | 102,000 |
| `Ride_Distance` | 102,000 |
| `Driver_Ratings` | 93,000 |
| `Customer_Rating` | 93,000 |

No separate Python data-cleaning script is included in the project folder.

---

# 🗄️ SQL Analysis

The project includes:

`OLA.sql`

The SQL analysis is designed around ten business questions.

### 1. Successful Bookings

Identifies completed/successful bookings.

```sql
SELECT *
FROM bookings
WHERE Booking_Status = 'Completed';
```

### 2. Average Ride Distance by Vehicle Type

```sql
SELECT
    Vehicle_Type,
    AVG(Ride_Distance) AS avg_distance
FROM bookings
GROUP BY Vehicle_Type;
```

### 3. Customer Cancellations

Determines the number of rides cancelled by customers.

### 4. Top 5 Customers by Number of Rides

```sql
SELECT
    Customer_ID,
    COUNT(Booking_ID) AS total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC
LIMIT 5;
```

### 5. Driver Cancellations Due to Personal & Car Issues

Measures rides cancelled because of personal or vehicle-related issues.

### 6. Maximum and Minimum Driver Ratings

Analyzes driver ratings for the relevant sedan category.

### 7. UPI Payments

Identifies bookings where the payment method was UPI.

```sql
SELECT *
FROM bookings
WHERE Payment_Method = 'UPI';
```

### 8. Average Customer Rating by Vehicle Type

```sql
SELECT
    Vehicle_Type,
    AVG(Customer_Rating) AS avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;
```

### 9. Total Booking Value of Completed Rides

```sql
SELECT
    SUM(Booking_Value) AS total_successful_value
FROM bookings
WHERE Booking_Status = 'Completed';
```

### 10. Incomplete Rides

Identifies incomplete rides together with their reasons.

---

## 📈 Power BI Dashboard

The Power BI file is:

`ola dashboard.pbix`

The dashboard contains **five pages**.

| Page | Focus |
|---|---|
| Overall | Overall booking performance |
| Vehicle Type | Vehicle category analysis |
| Revenue | Booking value and payment analysis |
| Cancellation | Cancellation analysis |
| Ratings | Customer and driver ratings |

---

## 1️⃣ Overall Performance

The Overall page focuses on:

- Total bookings
- Booking value
- Success rate
- Average rating
- Booking status breakdown
- Daily booking trend

### Key Dataset Metrics

| Metric | Value |
|---|---:|
| Total Bookings | 150,000 |
| Completed Bookings | 93,000 |
| Success Rate | 62% |
| Cancelled by Driver | 27,000 |
| Cancelled by Customer | 10,500 |
| No Driver Found | 10,500 |
| Incomplete Rides | 9,000 |

---

## 2️⃣ Vehicle Type Analysis

The Vehicle Type page compares ride performance across seven vehicle categories.

The dashboard focuses on:

- Booking value
- Success performance
- Ride distance
- Vehicle category comparison

### Total Ride Distance by Vehicle Type

| Vehicle Type | Total Ride Distance |
|---|---:|
| Auto | 625,615.53 km |
| Go Mini | 501,200.60 km |
| Go Sedan | 450,793.61 km |
| Bike | 378,666.33 km |
| Premier Sedan | 302,936.14 km |
| eBike | 179,456.17 km |
| Uber XL | 74,306.81 km |

**Auto has the highest total ride distance** among the vehicle types in the dataset.

---

## 3️⃣ Revenue Analysis

The Revenue page focuses on:

- Total revenue / booking value
- Average booking value
- Revenue by payment method
- Top customers by booking value

### Completed Booking Value

The total booking value associated with completed rides is:

**₹47,260,574**

The average booking value of completed rides is approximately:

**₹508.18**

### Payment Methods

Completed rides use:

- UPI
- Cash
- Uber Wallet
- Credit Card
- Debit Card

UPI is the most frequently used payment method among completed rides.

### Top 5 Customers by Booking Value

| Customer ID | Booking Value |
|---|---:|
| CID2674107 | ₹4,987 |
| CID7828101 | ₹4,722 |
| CID2706299 | ₹4,277 |
| CID4843078 | ₹4,228 |
| CID2978596 | ₹4,220 |

---

## 4️⃣ Cancellation Analysis

The Cancellation page examines why rides fail to complete.

It focuses on:

- Total cancelled rides
- Driver cancellations
- Customer cancellations
- No-driver-found bookings
- Customer cancellation reasons
- Driver cancellation reasons

### Customer Cancellation Reasons

| Reason | Count |
|---|---:|
| Wrong Address | 2,362 |
| Change of plans | 2,353 |
| Driver is not moving towards pickup location | 2,335 |
| Driver asked to cancel | 2,295 |
| AC is not working | 1,155 |

**Wrong Address** is the most common customer cancellation reason.

### Driver Cancellation Reasons

| Reason | Count |
|---|---:|
| Customer related issue | 6,837 |
| Customer was coughing/sick | 6,751 |
| Personal & Car related issues | 6,726 |
| More than permitted people | 6,686 |

The driver cancellation reasons are relatively evenly distributed, with **customer-related issues** being the most frequent category.

### Incomplete Ride Reasons

| Reason | Count |
|---|---:|
| Customer Demand | 3,040 |
| Vehicle Breakdown | 3,012 |
| Other Issue | 2,948 |

---

## 5️⃣ Ratings Analysis

The Ratings page focuses on:

- Average driver rating
- Average customer rating
- Highest-rated vehicle type
- Lowest-rated vehicle type
- Rating comparison by vehicle type

The dataset contains:

- 93,000 driver ratings
- 93,000 customer ratings

The dashboard is designed to compare satisfaction from both sides of the ride.

---

# 🔍 Key Business Questions

1. How many rides are successfully completed?
2. What is the overall booking success rate?
3. How does ride volume change over time?
4. What is the distribution of booking statuses?
5. Which vehicle types cover the greatest total distance?
6. Which vehicle types generate the highest booking value?
7. What is the average customer rating for each vehicle type?
8. What is the total value of successfully completed rides?
9. Which payment methods contribute to booking value?
10. Which customers generate the highest booking value?
11. How many rides are cancelled by customers?
12. How many rides are cancelled by drivers?
13. Why do customers cancel rides?
14. Why do drivers cancel rides?
15. Why do rides become incomplete?
16. How do customer and driver ratings compare?

---

# 💡 Key Insights

Based on analysis of the supplied `rideBookings.csv`:

### 📌 Booking Performance

- The dataset contains **150,000 bookings**.
- **93,000 bookings were completed**.
- The overall completion/success rate is **62%**.
- **27,000 rides were cancelled by drivers**.
- **10,500 rides were cancelled by customers**.
- **10,500 bookings had no driver found**.
- **9,000 rides were incomplete**.

### 📌 Vehicle Performance

- **Auto** has the highest total ride distance at approximately **625,616 km**.
- **Go Mini** ranks second with approximately **501,201 km**.
- **Uber XL** has the lowest total ride distance among the seven vehicle types.

### 📌 Revenue

- Completed rides generated approximately **₹47.26 million** in booking value.
- Average completed booking value is approximately **₹508.18**.
- UPI is the most frequently used payment method among completed rides.

### 📌 Cancellations

- Customer cancellations account for **10,500 bookings**.
- The most common customer cancellation reason is **Wrong Address**.
- Driver cancellations account for **27,000 bookings**.
- The most common driver cancellation reason is **Customer related issue**.

### 📌 Incomplete Rides

The three major incomplete-ride reasons are:

1. Customer Demand
2. Vehicle Breakdown
3. Other Issue

The counts are relatively close, suggesting that incomplete rides do not have one overwhelmingly dominant cause.

---

# 📷 Dashboard Preview

The project contains five Power BI dashboard preview images.

### Overall

![Overall Dashboard](Ola-Analytics-Dashboard/Slide1.PNG)

### Vehicle Type

![Vehicle Type Dashboard](Ola-Analytics-Dashboard/Slide2.PNG)

### Revenue

![Revenue Dashboard](Ola-Analytics-Dashboard/Slide3.PNG)

### Cancellation

![Cancellation Dashboard](Ola-Analytics-Dashboard/Slide4.PNG)

### Ratings

![Ratings Dashboard](Ola-Analytics-Dashboard/Slide5.PNG)

---

# 📁 Project Structure

```text
OLA data analyst project/
│
├── ola dashboard.pbix
│
├── Ola-Analytics-Dashboard/
│   ├── Slide1.PNG
│   ├── Slide2.PNG
│   ├── Slide3.PNG
│   ├── Slide4.PNG
│   └── Slide5.PNG
│
├── OLA-Data-Analyst-Project-1.pdf
│
├── Ola-Slidesuhub.pptx
│
├── OLA.sql
│
└── rideBookings.csv
```

---

# 🚀 How to Use This Project

## 1. Dataset

Open:

```text
rideBookings.csv
```

The file contains 150,000 ride-booking records.

## 2. SQL Analysis

Use:

```text
OLA.sql
```

Create/import the booking dataset into a SQL database and use the provided SQL queries to perform the analysis.

> Note: The supplied SQL file contains `CREATE VIEW` statements commented out and then queries against those views. If running the SQL file from a fresh database, the required views need to be created/uncommented first, or the underlying queries can be executed directly against the bookings table.

## 3. Power BI Dashboard

Open:

```text
ola dashboard.pbix
```

The report contains five dashboard sections:

- Overall
- Vehicle Type
- Revenue
- Cancellation
- Ratings

Use the navigation buttons inside the report to move between sections.

---

# 📌 Skills Demonstrated

- Data Analysis
- Data Cleaning & Preparation
- SQL
- MySQL
- Power BI
- Data Visualization
- Business Intelligence
- KPI Analysis
- Revenue Analysis
- Cancellation Analysis
- Customer Analysis
- Vehicle Performance Analysis
- Rating Analysis
- Dashboard Design
- Business Insights

---

# 📚 Conclusion

The OLA Data Analytics Project demonstrates how ride-booking data can be transformed into actionable business intelligence.

The analysis provides visibility into **booking success, vehicle performance, revenue, payment methods, cancellations, incomplete rides, and customer/driver satisfaction**.

The findings can help an OLA-like ride-hailing business identify operational problems, understand customer behavior, monitor vehicle performance, reduce cancellations, and improve the overall ride experience.

The project combines **SQL-based analysis with Power BI visualization** to demonstrate an end-to-end data analytics workflow.

---

# 👨‍💻 Author

**Divya Dev Raghuvanshi**
