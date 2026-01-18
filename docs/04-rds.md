# Relational Database Service (RDS)

This document explains how Amazon RDS (MySQL) is deployed, secured, and accessed within the project, and why specific architectural decisions were made.

---

## 1. Database Overview

- **Engine:** MySQL
- **Version:** 8.0
- **Instance Class:** db.t3.micro
- **Deployment:** Single-AZ (Multi-AZ–ready)
- **Publicly Accessible:** No

The database is deployed in **private subnets** and accessed only from approved EC2 instances within the VPC.

---

## 2. Why Use Amazon RDS

Amazon RDS is a **managed database service**, which means AWS handles:

- Database provisioning
- Patching and maintenance
- Backups and snapshots
- Monitoring and recovery

This allows the focus to remain on **application and infrastructure design**, rather than database administration.

---

## 3. RDS Network Placement

### VPC Integration
- The RDS instance resides in the same VPC as the EC2 instances.
- Communication occurs over **private IP addresses only**.

---

### Private Subnets

The RDS instance is associated with a **DB subnet group** that includes:

| Subnet | Availability Zone |
|------|------------------|
| Private Subnet A | us-east-1a |
| Private Subnet B| us-east-1b |

---

### Why Two Subnets Are Required

- AWS requires **at least two subnets in different Availability Zones** for RDS.
- Enables:
  - High availability
  - Automatic failover (if Multi-AZ is enabled)
  - Future scalability without redesign

Even in Single-AZ deployments, this requirement prepares the infrastructure for resilience.

---

## 4. Why RDS Should Be Private

The database is deployed in **private subnets** with no public IP.

### Security Benefits
- Prevents direct internet access
- Reduces attack surface
- Enforces application-only access

### Best Practice
- Databases should never be internet-facing
- Access should always be mediated through application layers

---

## 5. RDS Subnet Group

The DB subnet group defines **where RDS can be deployed** within the VPC.

### Purpose
- Restricts RDS to private subnets
- Ensures high availability across AZs
- Controls network isolation

---

## 6. RDS Security Groups

### Inbound Rules

| Port | Protocol | Source | Purpose |
|----|--------|--------|--------|
| 3306 | TCP | EC2 Security Group | MySQL access |

Only EC2 instances using the approved security group can connect to the database.

---

### Why Use Security Group References
- More secure than CIDR-based rules
- Automatically includes new EC2 instances
- Prevents accidental exposure

---

## 7. Database Access Flow

1. User connects to public EC2 via SSH
2. Application or user connects from EC2 to RDS
3. Traffic flows:
   - Private subnet → private subnet
   - Within the same VPC
   - Controlled by security groups

No traffic to the database passes through the internet.

---

## 8. Connecting to the Database

From an EC2 instance inside the VPC:

```bash
mysql -h <rds-endpoint> -u admin -p
