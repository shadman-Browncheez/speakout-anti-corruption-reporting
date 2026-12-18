<div align="center">

<img src="assets/banner.svg" alt="SpeakOut – Anti-Corruption Reporting System" width="100%"/>

<br/>

![C#](https://img.shields.io/badge/C%23-WinForms-239120?style=for-the-badge&logo=csharp&logoColor=white)
![.NET Framework](https://img.shields.io/badge/.NET_Framework-4.8-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL_Server-Express-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Visual Studio](https://img.shields.io/badge/Visual_Studio-2022-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white)

**A Windows desktop application where citizens can report corruption, anonymously if they choose, and investigators and admins can follow each case through to resolution.**

[Features](#-features) · [Workflow](#-case-workflow) · [Database](#-database-design) · [Run it locally](#-getting-started)

</div>

---

## 📖 About

**SpeakOut** gives people a safe channel to report bribery, fraud, nepotism and other kinds of corruption. Each report can carry evidence files, gets assigned to an investigator, and keeps a full status history, so the person who reported it can follow progress without having to chase anyone.

The app has **three roles**, and each one gets its own menu and dashboard after login.

## ✨ Features

<table>
<tr>
<td width="33%" valign="top">

### 📝 Reporter
- Register and log in
- Submit a new report: title, description, **type of corruption**, location and date
- **Submit anonymously** with one checkbox
- Attach **evidence files** (images, documents)
- View *My Reports* and *My Submitted Evidence*
- **Status tracker** for every report
- Comment thread with the investigator

</td>
<td width="33%" valign="top">

### 🕵️ Investigator
- Dashboard of assigned, in-progress and resolved cases
- *My Assigned Reports* list
- Review a report and **update its status**
- Add notes, which are saved to **progress history**
- View and download attachments
- Comment on cases

</td>
<td width="33%" valign="top">

### 🛠️ Admin
- Dashboard with totals for reports, pending reports, users and investigators
- View all reports
- **Assign reports to investigators**
- Full report history
- User management and adding users
- Investigator management and adding investigators

</td>
</tr>
</table>

**Corruption categories:** Bribery · Fraud · Graft · Misappropriation · Money Laundering · Nepotism · Patronage · Other

## 🔄 Case workflow

```mermaid
flowchart LR
    R([Reporter]) -->|"submit report<br/>(optional anonymous)<br/>+ evidence"| P[Pending]
    A([Admin]) -->|assign investigator| U[Under Investigation]
    P --> A
    U -->|investigator review<br/>notes → history| D{Decision}
    D -->|valid| RS[Resolved ✅]
    D -->|not valid| DS[Dismissed ❌]
    U <-.->|comments| R
```

## 🗄️ Database design

```mermaid
erDiagram
    USERS ||--o{ REPORTS : "submits (nullable when anonymous)"
    REPORTS ||--o{ EVIDENCE : has
    REPORTS ||--o{ COMMENTS : has
    USERS ||--o{ COMMENTS : writes
    REPORTS ||--o{ REPORTASSIGNMENTS : "assigned via"
    USERS ||--o{ REPORTASSIGNMENTS : "investigator"
    REPORTS ||--o{ REPORTHISTORY : "status log"
    USERS ||--o{ REPORTHISTORY : "changed by"

    USERS { int UserId PK
            nvarchar Name
            nvarchar Email UK
            nvarchar PasswordHash
            nvarchar Role "Reporter | Investigator | Admin" }
    REPORTS { int ReportId PK
              nvarchar Title
              nvarchar TypeOfCorruption
              nvarchar Location
              nvarchar Status
              bit IsAnonymous
              int SubmittedBy FK }
```

The full script, with demo accounts, is [`database/schema.sql`](database/schema.sql).

## 📁 Project structure

```
speakout-anti-corruption-reporting/
├── Program.cs                 # Entry point → Login form
├── Login.cs / Registration.cs
├── Reporter/                  # Dashboard, submit report, my reports, evidence, status tracker, comments
├── Investigator/              # Dashboard, assigned reports, review, attachments, progress history, comments
├── Admin/                     # Dashboard, all reports, assign, history, users, investigators
├── Resources/                 # Icons and backgrounds
├── App.config                 # Connection string ("dbcs")
├── database/schema.sql        # SQL Server schema and demo users
└── SpeakOut - Anti-Corruption Reporting System.sln
```

## 🚀 Getting started

**Requirements:** Windows, **Visual Studio 2019/2022** with the *.NET desktop development* workload, and **SQL Server Express** with SSMS.

1. **Clone**
   ```bash
   git clone https://github.com/shadman-Browncheez/speakout-anti-corruption-reporting.git
   ```
2. **Create the database.** Open `database/schema.sql` in SSMS and run it. This creates `SpeakDB`, every table and three demo users.
3. **Check the connection string** in `App.config`:
   ```xml
   <add name="dbcs" connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=SpeakDB;Integrated Security=True;" />
   ```
   Change `.\SQLEXPRESS` if your SQL Server instance has a different name.
4. Open the `.sln` file, **restore NuGet packages** (right-click the solution → *Restore NuGet Packages*), then press **F5**.

### 🔑 Demo accounts

| Role | Email | Password |
|---|---|---|
| Admin | `admin@speakout.test` | `admin123` |
| Investigator | `investigator@speakout.test` | `invest123` |
| Reporter | `reporter@speakout.test` | `report123` |

## 🧭 Roadmap

- [ ] Hash passwords (currently stored as plain text — fine for a demo, not for production)
- [ ] Email notification when a report's status changes
- [ ] Search and filter on the admin's all-reports view
- [ ] Export a case history to PDF

## 👥 Team

University group project built at **AIUB**.
Maintained by **[Sadab Shadman](https://github.com/shadman-Browncheez)**.

<div align="center">

⭐ Star the repo if you like it!

</div>
