# EngineerOS

## Engineering Analytics & Performance Monitoring System

EngineerOS is a data-driven engineering analytics project designed to monitor **employee productivity, task performance, sprint activity, effort variance, and software bug severity** using MySQL, Python, Pandas, and Matplotlib.

The project combines a relational database with Python-based analytics and KPI reporting to provide meaningful insights into engineering team performance.

---

## 🚀 Key Features

* Employee performance analysis
* Task productivity and delay analysis
* Sprint-wise task analysis
* Bug severity analysis
* Engineering KPI analytics
* Estimated vs. actual effort analysis
* Task completion and delay rates
* Bug closure and critical bug rates
* Python-based database connectivity
* Pandas-based data analysis
* Matplotlib-based visualizations
* GitHub-based project version control

---

## 🛠️ Technology Stack

| Technology                 | Purpose                             |
| -------------------------- | ----------------------------------- |
| **MySQL 8.0**              | Database management                 |
| **Python 3.14**            | Data analysis and automation        |
| **Pandas**                 | Data processing and analysis        |
| **Matplotlib**             | Data visualization                  |
| **MySQL Connector/Python** | Python–MySQL connectivity           |
| **SQLAlchemy**             | Database connectivity support       |
| **python-dotenv**          | Environment variable management     |
| **Git & GitHub**           | Version control and project hosting |

---

## 📊 Engineering KPIs

EngineerOS provides an `engineering_kpis` SQL view containing:

### Team Metrics

* Total employees
* Total tasks

### Task Performance

* Completed tasks
* Delayed tasks
* Delay rate
* Completion rate

### Effort Analysis

* Total estimated hours
* Total actual hours
* Total effort variance
* Effort variance percentage

### Bug Metrics

* Total bugs
* Open bugs
* Closed bugs
* Critical bugs
* Bug closure rate
* Critical bug rate

---

## 📈 Analytics Modules

### Employee Performance

Analyzes the number of tasks and total recorded hours for each employee.

Example output:

| Employee | Total Tasks | Total Hours |
| -------- | ----------: | ----------: |
| Rahul    |           2 |          28 |
| Priya    |           2 |          35 |
| Arjun    |           1 |           8 |
| Sneha    |           2 |          21 |
| Kiran    |           1 |          11 |

### Productivity Analysis

Identifies tasks where actual effort exceeded estimated effort.

The current dataset contains **5 delayed tasks with a total delay of 16 hours**.

### Bug Analysis

Analyzes bugs by severity.

Current dataset:

| Severity | Total Bugs |
| -------- | ---------: |
| Critical |          1 |
| High     |          2 |
| Medium   |          2 |
| Low      |          1 |

### Sprint Analysis

Provides sprint-wise task counts.

| Sprint   | Total Tasks |
| -------- | ----------: |
| Sprint 1 |           2 |
| Sprint 2 |           3 |
| Sprint 3 |           3 |

---

## 📊 Visualizations

EngineerOS generates visual reports using Matplotlib.

Current visualization outputs include:

* Employee productivity chart
* Employee productivity bar chart
* Bug severity chart

Generated images are stored in the `images/` directory.

---

## 📁 Project Structure

```text
EngineerOS/
│
├── analysis/
│   ├── bug_analysis.py
│   ├── bug_chart.py
│   ├── bug_chart with image.py
│   ├── charts.py
│   ├── connect.py
│   ├── employee_analysis.py
│   ├── employee_analysis_with_image.py
│   ├── productivity_analysis.py
│   ├── sprint_analysis.py
│   └── test_chart.py
│
├── dashboard/
│
├── data/
│
├── images/
│   ├── bug_severity_chart.png
│   ├── employee_productivity.png
│   └── employee_productivity_bar.png
│
├── reports/
│
├── sql/
│   ├── EngineerOS.sql
│   └── engineering_kpis.sql
│
├── .env
├── .gitignore
├── README.md
└── requirements.txt
```

---

## ⚙️ Setup

### 1. Clone the repository

```bash
git clone https://github.com/crajeshwari-0407/EngineerOS.git
cd EngineerOS
```

### 2. Install Python dependencies

```bash
pip install -r requirements.txt
```

### 3. Configure environment variables

Create a `.env` file in the project root:

```text
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=EngineerOS
```

**Do not commit `.env` or database credentials to GitHub.**

### 4. Configure the MySQL database

Open MySQL and execute the database script:

```text
sql/EngineerOS.sql
```

Then execute:

```text
sql/engineering_kpis.sql
```

This creates the `engineering_kpis` view used for engineering KPI reporting.

---

## ▶️ Running the Analytics

### Test database connectivity

```bash
python analysis/connect.py
```

### Employee analysis

```bash
python analysis/employee_analysis.py
```

### Productivity analysis

```bash
python analysis/productivity_analysis.py
```

### Bug analysis

```bash
python analysis/bug_analysis.py
```

### Sprint analysis

```bash
python analysis/sprint_analysis.py
```

### Generate employee visualization

```bash
python analysis/employee_analysis_with_image.py
```

---

## 🔍 Project Workflow

```text
MySQL Database
      ↓
SQL Queries & KPI View
      ↓
Python Database Connection
      ↓
Pandas Data Analysis
      ↓
Engineering Metrics
      ↓
Matplotlib Visualizations
      ↓
Performance Insights
```

---

## 🎯 Project Objective

The objective of EngineerOS is to demonstrate how engineering data can be transformed into actionable performance insights.

The project focuses on answering questions such as:

* How many tasks are completed?
* Which tasks are delayed?
* How much effort exceeded the estimate?
* How productive is each employee?
* How many bugs are critical?
* How are tasks distributed across sprints?
* What engineering KPIs can be derived from operational data?

---

## 💡 Skills Demonstrated

This project demonstrates practical experience with:

* SQL database design and querying
* MySQL
* Python programming
* Pandas data analysis
* Data visualization
* KPI development
* Database connectivity
* Environment variable management
* Data-driven problem solving
* Git and GitHub
* Software engineering analytics

---

## 🔮 Future Improvements

Potential future enhancements include:

* Interactive engineering dashboard
* Automated KPI reports
* More advanced productivity metrics
* Employee trend analysis
* Sprint velocity analysis
* Historical KPI tracking
* Automated report generation
* Improved visualization and dashboarding

---

## 👩‍💻 Author

**Rajeshwari**

EngineerOS — Engineering Analytics & Performance Monitoring System
