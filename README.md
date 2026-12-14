# CloudVault: Zero-Trust AWS Storage & FinOps Governance Architecture

CloudVault is a security-first, cost-governed AWS storage architecture built in **Asia Pacific (Sydney) — `ap-southeast-2`**. It implements defense-in-depth S3 data protection, least-privilege IAM boundaries, management-plane audit logging, and automated FinOps spend guardrails—designed to stay strictly within AWS Free Tier constraints.

---

## Architecture Overview

```text
+---------------------------------------------------------------------------+
|                        AWS Account (FinOps Guardrail)                     |
|   [ AWS Budgets: Recurring Monthly Cap + 80% Actual Spend Email Alert ]   |
+---------------------------------------------------------------------------+
                                      |
                                      v
+---------------------------------------------------------------------------+
|                     Region: ap-southeast-2 (Sydney)                       |
|                                                                           |
|  +-----------------------+     AssumeRole     +------------------------+  |
|  |  Compute Principal    | -----------------> |  CloudVault-ServiceRole|  |
|  |  (EC2 / Lambda)       |                    |  (Least-Privilege IAM) |  |
|  +-----------------------+                    +------------------------+  |
|                                                           |               |
|                                   Scoped List/Get/Put     |               |
|                                   (No Delete Permissions) v               |
|  +---------------------------------------------------------------------+  |
|  |  Hardened S3 Vault (cloudvault-docs-raveena-2026)                   |  |
|  |  • Block All Public Access: ON    • Versioning: Enabled             |  |
|  |  • Encryption: SSE-S3 (AES-256)   • Lifecycle: Glacier IR -> Expire |  |
|  +---------------------------------------------------------------------+  |
|                                      |                                    |
|                         Management API Audit Trail                        |
|                                      v                                    |
|  +---------------------------------------------------------------------+  |
|  |  AWS CloudTrail (cloudvault-management-trail)                       |  |
|  |  • Captures Read & Write Control-Plane Events                       |  |
|  +---------------------------------------------------------------------+  |
+---------------------------------------------------------------------------+