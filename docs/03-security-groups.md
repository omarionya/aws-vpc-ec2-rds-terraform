# Security

This document explains how security is implemented in the project using AWS security groups and network isolation to protect EC2 instances and the RDS database.

---

## 1. Security Design Principles

This project follows these core AWS security principles:

- Least privilege access
- Network isolation
- No public access to databases
- Security group–based access control
- Layered security (network + instance)

---

## 2. Security Groups Overview

Security groups act as **stateful virtual firewalls** that control inbound and outbound traffic to AWS resources.

### Security Groups Used

| Security Group | Attached To | Purpose |
|---------------|------------|--------|
| EC2 Security Groups | Public & Private EC2 | SSH access and internal communication |
| RDS Security Group | RDS MySQL | Allow database access from EC2 only |

---

## 3. EC2 Security Group

### Inbound Rules

| Port | Protocol | Source | Purpose |
|----|--------|-------|--------|
| 22 | TCP | Your public IP | SSH access |
| All | All | 10.0.0.0/16 | Internal VPC communication |

### Why these rules?

- **SSH (22)**
  Allows administrators to connect securely to EC2 instances.

- **Internal VPC traffic**
  Enables communication between EC2 instances across subnets.

---

### Outbound Rules

| Port | Protocol | Destination | Purpose |
|----|--------|------------|--------|
| All | All | 0.0.0.0/0 | Internet and internal access |

### Why allow all outbound?
- Required for:
  - OS updates
  - Package installation
  - Database connections
  - External service calls

Security groups are **stateful**, so response traffic is automatically allowed.

---

## 4. RDS Security Group

### Inbound Rules

| Port | Protocol | Source | Purpose |
|----|--------|--------|--------|
| 3306 | TCP | EC2 Security Group | MySQL access |

### Why reference EC2 security group?
- More secure than CIDR blocks
- Automatically allows new EC2 instances using the same SG
- Prevents access from outside the VPC

---

### Outbound Rules

| Port | Protocol | Destination | Purpose |
|----|--------|------------|--------|
| All | All | 0.0.0.0/0 | Required for internal AWS services |

---

## 5. Why RDS is NOT Publicly Accessible

- `publicly_accessible = false`
- No public IP assigned
- Only reachable from inside the VPC

### Security Benefits
- Prevents internet-based attacks
- Eliminates brute-force login attempts
- Enforces application-layer access only

---

## 6. Security Group vs NACLs

| Feature | Security Groups | NACLs |
|------|---------------|------|
| Scope | Instance level | Subnet level |
| Stateful | Yes | No |
| Rules | Allow only | Allow & deny |

This project uses **security groups only**, as they provide sufficient protection and simplicity.

---

## 7. Common Security Misconfigurations

- Opening RDS port `3306` to `0.0.0.0/0`
- Using CIDR blocks instead of security group references
- Sharing EC2 key pairs
- Allowing SSH from all IPs permanently
- Placing databases in public subnets

---

## 8. Best Practices Followed

- Database isolated in private subnets
- Access controlled via security groups
- No hard-coded IPs for internal access
- Minimal inbound access
- Separation of concerns (EC2 vs RDS SGs)

---

## 9. Summary

The security architecture:
- Protects critical resources
- Restricts access to approved components only
- Prevents direct internet exposure
- Follows AWS security best practices
- Supports scalable and secure growth
