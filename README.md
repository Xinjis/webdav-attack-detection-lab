# WebDAV Misconfiguration Detection Lab

A defensive-first security lab demonstrating how a misconfigured WebDAV service allowing authenticated write operations can lead to remote file upload and how defenders can detect and mitigate this behavior.

The lab focuses on:

• WebDAV misconfiguration abuse  
• HTTP method analysis  
• log-based detection  
• defensive hunting workflows  
• practical hardening strategies  

---

# Overview

WebDAV is often used to enable remote file management over HTTP.  
However, when misconfigured, it may allow authenticated users to upload or modify files remotely.

This lab demonstrates how such a scenario can occur and how defenders can detect suspicious activity through log analysis and monitoring.

The environment intentionally exposes a WebDAV endpoint that allows authenticated file uploads.

---

# Lab Architecture

```
Attacker (Kali)
      │
      │  HTTP PUT / PROPFIND
      ▼
Landing (Nginx)
      │
      ▼
Apache WebDAV
      │
      ▼
Logs + Detection Script
```

Components included in the lab:

• **Landing page (Nginx)** – documentation and guidance  
• **Apache WebDAV server** – intentionally misconfigured service  
• **Detection script** – quick log hunting tool  
• **Hardening configurations** – mitigation examples  

---

# Attack Scenario

The lab demonstrates a typical misconfiguration scenario:

1. An exposed WebDAV endpoint allows authenticated access  
2. A user uploads a file using the HTTP **PUT** method  
3. The uploaded file becomes accessible through the service  
4. Logs reveal the WebDAV activity and allow detection  

Example interaction:

curl -u bob:password123 -T file.txt http://localhost:8080/webdav/file.txt

Retrieve uploaded file:

curl -u bob:password123 http://localhost:8080/webdav/file.txt

This demonstrates remote content modification through WebDAV.

---

# Detection Strategy

The lab includes a simple hunting script to help defenders identify suspicious WebDAV activity.

Location: detection/quick_hunt.sh
The script searches logs for suspicious patterns such as:

• HTTP **PUT** requests  
• unusual WebDAV methods  
• authentication attempts  
• file modification activity  

Example usage:

./detection/quick_hunt.sh

This provides a quick overview of potential WebDAV abuse.

---

# Blue Team Observables

Defenders should monitor for:

• **PUT requests** to WebDAV directories  
• unusual WebDAV methods such as  
  - MOVE  
  - MKCOL  
  - DELETE  
• repeated authentication failures  
• file creation inside WebDAV directories  

These indicators can reveal unauthorized file uploads or misuse of exposed WebDAV services.

---

# Hardening Profiles

The repository includes two example hardening configurations.

## Level 1 – Restrict Dangerous Methods

This configuration keeps WebDAV enabled but blocks dangerous write operations.

Allowed:

GET  
HEAD  
OPTIONS  
PROPFIND  

Blocked:

PUT  
DELETE  
MOVE  
MKCOL  

Use case:

Reduce attack surface while keeping read functionality.

---

## Level 2 – Disable WebDAV

This configuration disables WebDAV completely and denies access to the endpoint.

Use case:

When WebDAV is not required in production environments.

---

---

# Learning Goals

After completing this lab you should understand:

• how WebDAV misconfigurations can lead to remote file upload  
• how to detect suspicious HTTP methods  
• how defenders can hunt for WebDAV abuse  
• how simple configuration changes can mitigate the risk  

---

# Lab Demonstration

### Landing Page
![Landing](screenshots/landing.png)

### WebDAV Enumeration (PROPFIND)
![PROPFIND](screenshots/propfind.png)

### File Upload via PUT
![Upload](screenshots/upload.png)

### Uploaded File Retrieval
![Retrieval](screenshots/retrieval.png)

### Detection Output
![Detection](screenshots/detection.png)

These screenshots illustrate the full workflow demonstrated in the lab:

1. WebDAV enumeration  
2. Remote file upload using PUT  
3. Retrieval of uploaded content  
4. Detection through log analysis

---

# Researcher

Jhonmel Sánchez  
Security Research / Detection Engineering

LinkedIn  
https://www.linkedin.com/in/jalejandro-sanchez-gonzalez/

---

# Repository Structure

```
webdav-attack-detection-lab
│
├── detection/
│   └── quick_hunt.sh
│
├── hardening/
│   ├── level1-restrict-methods.conf
│   └── level2-disable-webdav.conf
│
├── landing/
│   └── html/
│
├── screenshots/
│
├── docker-compose.yml
└── README.md
```

This structure separates the attack simulation, detection logic, and hardening examples to make the lab easier to explore.

---

# Disclaimer

This project is intended for **educational and defensive security research only**.

Do not deploy vulnerable configurations in production environments.