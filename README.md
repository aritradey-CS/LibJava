# Online Bookstore

A simple online bookstore application built with Java Servlets, JSP, and H2 Database.

## Prerequisites

To run this project on a different system using VS Code, you need to install the following:

### 1. Java Development Kit (JDK)
-   **Version**: JDK 8 or higher (JDK 11 or 17 recommended).
-   **Download**: [Adoptium Temurin](https://adoptium.net/) or [Oracle JDK](https://www.oracle.com/java/technologies/downloads/).
-   **Verify**: Run `java -version` and `javac -version` in your terminal.

### 2. Apache Maven
-   **Description**: Build automation tool used for this project.
-   **Download**: [Apache Maven](https://maven.apache.org/download.cgi).
-   **Verify**: Run `mvn -version` in your terminal.

### 3. Visual Studio Code
-   **Download**: [VS Code](https://code.visualstudio.com/).

### 4. VS Code Extensions
Install the **"Extension Pack for Java"** by Microsoft. This pack includes:
-   Language Support for Java(TM) by Red Hat
-   Debugger for Java
-   Maven for Java
-   Project Manager for Java

## How to Run in VS Code

1.  **Open the Project**:
    -   Open VS Code.
    -   Go to `File` > `Open Folder...` and select the `online-bookstore` folder (the one containing `pom.xml`).

2.  **Wait for Initialization**:
    -   VS Code will detect the Maven project and import dependencies. Wait for the process to finish (check the status bar).

3.  **Run the Server**:
    -   Open the terminal in VS Code (`Ctrl + ` `).
    -   Run the following command:
        ```bash
        mvn jetty:run
        ```

4.  **Access the Application**:
    -   Open your browser and go to: `http://localhost:8080/`

## Features
-   User Registration and Login
-   Browse Books
-   H2 In-Memory Database (data resets on restart)
