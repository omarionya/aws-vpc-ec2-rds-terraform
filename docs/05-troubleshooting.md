# AWS Troubleshooting Summary

| Issue | Symptoms | Root Cause | Solution |
|-------|----------|------------|---------|
| **EC2 Internet Connectivity** | Private EC2 cannot access the internet; ping fails; DNS resolution fails | NAT Gateway missing/misconfigured; private route table missing NAT route; subnet not associated; ACL blocking | Verify NAT Gateway; check private route table points to NAT; confirm subnet association; check ACL; test with `curl` |
| **RDS Access from EC2** | Cannot connect to MySQL; timeout; NXDOMAIN | RDS SG does not allow EC2 inbound TCP 3306; EC2 SG outbound missing; RDS in wrong subnet; DNS hostnames disabled | Allow EC2 SG outbound TCP 3306; allow RDS SG inbound from EC2 SG; verify DB subnet group; enable DNS support/hostnames; connect from EC2 inside VPC |
| **SSH Connections** | Timeout; host unreachable; permission denied | Wrong key pair or permissions; SG missing SSH; no public IP; firewall blocking | Correct key permissions (`chmod 400`); SG allows SSH from IP; ensure public IP; test SSH connection |
| **DNS Resolution** | Cannot resolve RDS endpoint; NXDOMAIN | VPC DNS support/hostnames disabled; EC2 cannot reach DNS resolver | Enable DNS hostnames/support in VPC; restart EC2 network service; test with `nslookup` |
| **Terraform Deployment** | Apply fails; route tables wrong; resource conflicts; out-of-sync state | Missing `depends_on`; incorrect associations; duplicate identifiers; manual AWS changes | Add `depends_on`; verify route tables; use unique resource names; refresh state (`terraform refresh`, `plan`, `apply`) |

---

