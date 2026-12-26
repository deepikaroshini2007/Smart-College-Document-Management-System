# Smart College Document Management System

\<p align="center">
&#x20; A Java-based desktop application for simplifying college document requests, approvals, and processing.
\</p>

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge\&logo=openjdk\&logoColor=white)" alt="Java">
&#x20; \<img src="[https://img.shields.io/badge/Java%20Swing-Desktop%20Application-blue?style=for-the-badge](https://img.shields.io/badge/Java%20Swing-Desktop%20Application-blue?style=for-the-badge)" alt="Java Swing">
&#x20; \<img src="[https://img.shields.io/badge/Oracle-Database-F80000?style=for-the-badge&logo=oracle&logoColor=white](https://img.shields.io/badge/Oracle-Database-F80000?style=for-the-badge\&logo=oracle\&logoColor=white)" alt="Oracle">
&#x20; \<img src="[https://img.shields.io/badge/JDBC-Connectivity-green?style=for-the-badge](https://img.shields.io/badge/JDBC-Connectivity-green?style=for-the-badge)" alt="JDBC">
\</p>

---

## Overview

The **Smart College Document Management System** is a Java-based desktop application designed to digitize and simplify the process of requesting, approving, and processing academic documents within a college.

The application provides a centralized platform where students can submit document requests and track their progress. Staff Advisors, Heads of Departments (HODs), and Administrators can manage requests through a structured approval workflow.

The system aims to reduce manual paperwork, improve transparency, and make document processing more organized and efficient.

## Key Features

### Student Module

- Student registration and login
- Submit document requests
- View request history
- Track document request status
- Receive notifications
- Manage profile information

### Staff Advisor Module

- View student document requests
- Review submitted requests
- Approve or reject requests
- Forward requests to HOD when required
- Provide remarks during approval

### HOD Module

- Review requests forwarded by Staff Advisors
- Approve or reject document requests
- Provide approval remarks
- View profile information

### Admin Module

- Manage document types and fees
- Manage Staff Advisor and HOD accounts
- View and manage document requests
- Process approved document requests
- Update document collection status

---

## Application Workflow

The application follows a structured document request and approval process.

```mermaid
flowchart TD
    A[Student Login] --> B[Submit Document Request]
    B --> C[Staff Advisor Review]
    C -->|Rejected| D[Student Notification]
    C -->|Approved| E{HOD Approval Required?}
    E -->|Yes| F[HOD Review]
    E -->|No| G[Admin Processing]
    F -->|Rejected| D
    F -->|Approved| G
    G --> H[Document Ready for Collection]
    H --> I[Student Notification]
```

### Workflow Diagram

\<p align="center">
&#x20; \<img src="docs/screenshots/workflow\.jpg" width="85%" alt="Application Workflow Diagram">
\</p>

---

## System Architecture

The application follows a three-layer architecture that separates the user interface, application logic, and database operations.

### Architecture Layers

- **Presentation Layer:** Java Swing interfaces for Students, Staff Advisors, HODs, and Admins.
- **Application Layer:** Java classes responsible for authentication, request management, approval workflows, and business logic.
- **Database Layer:** Oracle Database connected through JDBC to store and retrieve application data.

---

## Application Screenshots

Explore the application's major interfaces.

### Authentication

\<p align="center">   \<img src="docs/screenshots/login_page.png" width="48%" alt="Login Page">   \<img src="docs/screenshots/registration_dashboard.png" width="48%" alt="Student Registration"> \</p>

### Document Request Management

\<p align="center">   \<img src="docs/screenshots/document_request_dashboard.png" width="48%" alt="Document Request">   \<img src="docs/screenshots/myrequests_dashboard.png" width="48%" alt="My Requests">   \<img src="docs/screenshots/mynotifications_dashboard.png" width="48%" alt="My Notifications"> \</p>

### HOD Module

\<p align="center">   \<img src="docs/screenshots/hod_dashboard.png" width="48%" alt="HOD Dashboard">   \<img src="docs/screenshots/hod%20approval.png" width="48%" alt="HOD Approval">   \<img src="docs/screenshots/hod_profile.png" width="48%" alt="HOD Profile"> \</p>

### Administration Module

\<p align="center">   \<img src="docs/screenshots/admin_dashboard.png" width="48%" alt="Admin Dashboard">   \<img src="docs/screenshots/adminview_dashboard.png" width="48%" alt="Admin View Dashboard">   \<img src="docs/screenshots/manage%20accounts.png" width="48%" alt="Manage Accounts">   \<img src="docs/screenshots/manage%20document.png" width="48%" alt="Manage Documents"> \</p>

\<p align="center">   \<i>Application interface previews\</i> \</p>

---

## System Design Diagrams

### Use Case Diagram

\<p align="center">   \<img src="docs/screenshots/usecase%20fi.jpg" width="85%" alt="Use Case Diagram"> \</p>

### Class Diagram

\<p align="center">   \<img src="docs/screenshots/cls%20diagram.png" width="85%" alt="Class Diagram"> \</p>

---

## Technology Stack

| Technology  | Purpose                  |
| ----------- | ------------------------ |
| Java        | Application development  |
| Java Swing  | Graphical User Interface |
| Oracle SQL  | Database management      |
| JDBC        | Database connectivity    |
| Eclipse IDE | Development environment  |

## Database Design

The application uses Oracle Database to store and manage application data.

### Main Database Tables

- `USERS`
- `STUDENT`
- `DOCUMENT_TYPE`
- `DOCUMENT_REQUEST`
- `APPROVAL`
- `STAFF_ADVISOR`
- `HOD`
- `ADMIN`
- `ADMIN_PROCESS`
- `NOTIFICATION`

Database setup and reference queries are available in the `sql` directory.

## Installation and Setup

### Prerequisites

- Java Development Kit (JDK)
- Eclipse IDE
- Oracle Database
- Oracle JDBC Driver

### Steps to Run

1. Clone this repository:

   ```bash
   git clone https://github.com/deepikaroshini2007/Smart-College-Document-Management-System.git
   ```

2. Open Eclipse IDE.

3. Import the project into Eclipse.

4. Configure the Oracle database connection.

5. Execute the required database setup SQL script.

6. Add the Oracle JDBC driver to the project.

7. Configure database credentials.

8. Run `DocumentManagementApp.java`.

## Request Statuses

| Status               | Description                           |
| -------------------- | ------------------------------------- |
| Pending              | Request submitted and awaiting review |
| Sent to HOD          | Forwarded for HOD approval            |
| Approved             | Request approved                      |
| Rejected             | Request rejected                      |
| Processing           | Document being processed by Admin     |
| Ready for Collection | Document available for collection     |

## Future Enhancements

- Email and SMS notifications
- Digital document verification
- Downloadable digital certificates
- Advanced request analytics
- Enhanced role-based access control

---

## Author

**S. Deepika**

Computer Science and Engineering

---

\<p align="center">
&#x20; \<b>Smart College Document Management System\</b>
\</p>
