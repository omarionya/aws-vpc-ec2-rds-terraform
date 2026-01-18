# Networking

This document explains the networking design of the project and how AWS VPC components work together to provide secure, highly available connectivity.

---

## 1. Virtual Private Cloud (VPC)

- **CIDR Block:** `10.0.0.0/16`
- The VPC provides logical isolation for all resources in this project.
- All EC2 instances, RDS databases, gateways, and route tables exist within this VPC.

### Why a VPC?
- Isolates workloads from other AWS customers
- Enables private networking
- Provides control over IP addressing, routing, and security

---

## 2. Subnets

The VPC is divided into **three subnets** across **two Availability Zones**.

### Subnet Layout

| Subnet Name | Type | CIDR | Availability Zone | Purpose |
|------------|------|------|------------------|--------|
| Public Subnet | Public | 10.0.1.0/24 | us-east-1a | Public EC2, NAT Gateway |
| Private Subnet A | Private | 10.0.2.0/24 | us-east-1a | Application EC2 |
| Private Subnet B | Private | 10.0.3.0/24 | us-east-1b | RDS (High Availability) |

---

### Why one public subnet?
- Hosts internet-facing resources
- Required for:
  - Internet Gateway access
  - NAT Gateway placement
  - Bastion or jump host EC2

---

### Why two private subnets?
- AWS RDS requires **at least two subnets in different Availability Zones**
- Provides:
  - High availability
  - Automatic failover
  - Fault tolerance

---

## 3. Internet Gateway (IGW)

The Internet Gateway enables **direct internet access** for resources in public subnets.

### Purpose
- Allows inbound and outbound internet traffic
- Required for:
  - Public EC2 instances
  - NAT Gateway functionality

### Why an IGW?
- Without it:
  - Public subnets cannot access the internet
  - SSH from local machines will fail
  - NAT Gateway cannot operate

---

## 4. NAT Gateway

The NAT Gateway allows **private subnet resources to access the internet** without being publicly reachable.

### Purpose
- Enables outbound-only internet access
- Used by:
  - Private EC2 instances
  - RDS (patching, monitoring, DNS resolution)

### Why a NAT Gateway?
- Private resources need internet access for:
  - Software updates
  - Package installations
  - External service calls
- Prevents inbound internet traffic

### Security Benefit
- No public IPs on private resources
- Inbound traffic from the internet is blocked

---

## 5. Route Tables

Two route tables are used to control traffic flow.

### Route Table Overview

| Route Table | Associated Subnets | Purpose |
|------------|-------------------|--------|
| Public Route Table | Public Subnet | Internet access via IGW |
| Private Route Table | Private Subnet A & B | Internet access via NAT Gateway |

---

### Public Route Table

| Destination | Target |
|------------|--------|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

**Purpose**
- Enables internet connectivity for public EC2 and NAT Gateway

---

### Private Route Table

| Destination | Target |
|------------|--------|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | NAT Gateway |

**Purpose**
- Allows private resources outbound internet access
- Blocks direct inbound internet traffic

---

## 6. RDS Networking

### Why RDS is deployed in private subnets
- Databases should not be exposed to the internet
- Reduces attack surface
- Access is restricted to approved EC2 security groups only

### Best Practices
- `publicly_accessible = false`
- Use private subnets only
- Control access via security groups

---

### RDS Subnet Group

- Includes **two private subnets in different Availability Zones**
- Enables:
  - High availability
  - Failover support
  - Resilience against AZ failure

---

## 7. Common Networking Issues

- Missing NAT Gateway route in private route table
- Incorrect subnet–route table association
- RDS security group not allowing EC2 access
- DNS hostnames disabled in the VPC
- Attempting to connect to RDS from outside the VPC

---

## 8. Summary

This networking design:
- Separates public and private workloads
- Provides secure outbound internet access
- Protects database resources
- Supports scalability and high availability
- Follows AWS best practices
