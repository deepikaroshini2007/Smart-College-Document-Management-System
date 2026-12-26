# Smart College Document Management System

<p align="center">
  A Java-based desktop application for managing college document requests, approvals, and collection through a structured digital workflow.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-Swing-orange?style=for-the-badge&logo=java" alt="Java">
  <img src="https://img.shields.io/badge/Database-Oracle-red?style=for-the-badge&logo=oracle" alt="Oracle">
  <img src="https://img.shields.io/badge/IDE-Eclipse-purple?style=for-the-badge&logo=eclipseide" alt="Eclipse">
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" alt="Project Status">
</p>

---

## Overview

The **Smart College Document Management System** is a desktop-based application developed to simplify and manage the process of requesting official college documents.

Students can submit document requests and track their status through the application. Staff Advisors and HODs can review and approve requests, while the Admin manages document processing and collection.

The system aims to reduce manual paperwork, improve communication, and make the document request process more organized and transparent.

## Key Features

| Module | Features |
|---|---|
| Student | Registration, login, document requests, request tracking, notifications |
| Staff Advisor | Review student requests and forward them for further approval |
| HOD | Review requests and approve or reject them |
| Admin | Manage accounts, document types, and document processing |
| Notification | Updates on request progress and collection readiness |
| Request Tracking | Track requests through different processing stages |

## Application Workflow

The application follows a structured approval and document processing workflow.

```mermaid
flowchart TD
    A[Student Login] --> B[Submit Document Request]
    B --> C[Staff Advisor Review]
    C --> D{Approval Required?}
    D -->|Yes| E[HOD Review]
    D -->|No| F[Admin Processing]
    E --> G{HOD Decision}
    G -->|Approved| F
    G -->|Rejected| H[Request Rejected]
    F --> I[Document Processing]
    I --> J[Ready for Collection]
    J --> K[Student Notification]
```

## Workflow Diagram

<p align="center">
  <img src="docs/screenshots/workflow.jpg" width="90%" alt="Application Workflow Diagram">
</p>

## Application Preview

A preview of the five main interfaces of the application.

<table>
  <tr>
    <td align="center"><strong>Login Page</strong></td>
    <td align="center"><strong>Student Dashboard</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/login_page.png" width="100%" alt="Login Page"></td>
    <td align="center"><img src="docs/screenshots/myrequests_dashboard.png" width="100%" alt="Student Dashboard"></td>
  </tr>
  <tr>
    <td align="center"><strong>Staff Advisor Dashboard</strong></td>
    <td align="center"><strong>HOD Dashboard</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/[STAFF_ADVISOR_FILENAME]" width="100%" alt="Staff Advisor Dashboard"></td>
    <td align="center"><img src="docs/screenshots/hod_dashboard.png" width="100%" alt="HOD Dashboard"></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><strong>Admin Dashboard</strong></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="docs/screenshots/admin_dashboard.png" width="75%" alt="Admin Dashboard"></td>
  </tr>
</table>

<p align="center">
  <em>Explore the complete application gallery below.</em>
</p>

<details>
<summary><strong>View All Application Screenshots</strong></summary>

### Authentication

| Login Page | Student Registration |
|---|---|
| <img src="docs/screenshots/login_page.png" width="100%" alt="Login Page"> | <img src="docs/screenshots/registration_dashboard.png" width="100%" alt="Student Registration"> |

### Student Module

| Document Request | My Requests |
|---|---|
| <img src="docs/screenshots/document_request_dashboard.png" width="100%" alt="Document Request"> | <img src="docs/screenshots/myrequests_dashboard.png" width="100%" alt="My Requests"> |

| My Notifications |
|---|
| <img src="docs/screenshots/mynotifications_dashboard.png" width="75%" alt="My Notifications"> |

### Staff Advisor Module

Add the Staff Advisor dashboard screenshot here once its filename is confirmed.

### HOD Module

| HOD Dashboard | HOD Approval |
|---|---|
| <img src="docs/screenshots/hod_dashboard.png" width="100%" alt="HOD Dashboard"> | <img src="docs/screenshots/hod%20approval.png" width="100%" alt="HOD Approval"> |

| HOD Profile |
|---|
| <img src="docs/screenshots/hod_profile.png" width="75%" alt="HOD Profile"> |

### Administration Module

| Admin Dashboard | Admin View Dashboard |
|---|---|
| <img src="docs/screenshots/admin_dashboard.png" width="100%" alt="Admin Dashboard"> | <img src="docs/screenshots/adminview_dashboard.png" width="100%" alt="Admin View Dashboard"> |

| Manage Accounts | Manage Documents |
|---|---|
| <img src="docs/screenshots/manage%20accounts.png" width="100%" alt="Manage Accounts"> | <img src="docs/screenshots/manage%20document.png" width="100%" alt="Manage Documents"> |

</details>

## System Design Diagrams

### Use Case Diagram

<p align="center">
  <img src="docs/screenshots/usecase%20fi.jpg" width="90%" alt="Use Case Diagram">
</p>

### Class Diagram

<p align="center">
  <img src="docs/screenshots/cls%20diagram.png" width="90%" alt="Class Diagram">
</p>

## System Architecture

The application follows a layered architecture to separate user interface operations, application logic, and database interactions.

| Layer | Description |
|---|---|
| Presentation Layer | Java Swing interfaces for different user roles |
| Application Layer | Handles login, request submission, approval, and processing operations |
| Database Layer | Oracle Database stores user details, requests, approvals, and notifications |

## Technology Stack

| Technology | Purpose |
|---|---|
| Java | Core application development |
| Java Swing | Graphical User Interface |
| Oracle SQL | Database management |
| JDBC | Java and Oracle database connectivity |
| Eclipse IDE | Development environment |

## Database Design

The application uses Oracle Database to store and manage application data.

### Main Database Tables

| Table Name | Purpose |
|---|---|
| `USERS` | Stores user login and account information |
| `STUDENT` | Stores student details |
| `DOCUMENT_TYPE` | Stores available document types |
| `DOCUMENT_REQUEST` | Stores student document requests |
| `APPROVAL` | Stores approval and rejection details |
| `STAFF_ADVISOR` | Stores Staff Advisor information |
| `HOD` | Stores HOD information |
| `ADMIN` | Stores Admin information |
| `ADMIN_PROCESS` | Stores document processing details |
| `NOTIFICATION` | Stores notifications for users |

## Installation and Setup

Follow these steps to run the project locally.

### Prerequisites

- Java Development Kit (JDK)
- Eclipse IDE
- Oracle Database
- Oracle JDBC Driver

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/deepikaroshini2007/Smart-College-Document-Management-System.git
   ```

2. Open Eclipse IDE.
3. Import the downloaded project into Eclipse.
4. Configure the Oracle Database connection.
5. Add the Oracle JDBC Driver to the project's build path.
6. Update the database connection details according to your Oracle configuration.
7. Run the main class:

   ```java
   DocumentManagementApp
   ```

### Database Configuration

Configure the Oracle database connection using your local database details.

- Database: Oracle
- Service Name: `orcl`
- Port: `1522`

Update the username, password, and connection details according to your environment.

## Request Statuses

| Status | Description |
|---|---|
| Pending | Request submitted and waiting for review |
| Sent to HOD | Request forwarded to the HOD for approval |
| Approved | Request successfully approved |
| Rejected | Request rejected during the approval process |
| Processing | Approved request is being processed by Admin |
| Ready for Collection | Document is ready for the student to collect |

## Future Enhancements

- Online document request submission and tracking.
- Email and SMS notifications.
- Digital document delivery.
- Enhanced reporting and analytics.
- Improved security and access control.

---

## Author

**S. Deepika**

Computer Science and Engineering

---

<p align="center">
  <em>Smart College Document Management System — Making college document requests simpler and more organized.</em>
</p>
