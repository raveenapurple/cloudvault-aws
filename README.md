# CloudVault — Automated AWS Secure Storage & FinOps Platform

[![Terraform CI](https://github.com/raveenapurple/cloudvault-aws/actions/workflows/terraform.yml/badge.svg)](https://github.com/raveenapurple/cloudvault-aws/actions/workflows/terraform.yml)

**CloudVault** is an Infrastructure-as-Code (IaC) reference architecture built with **Terraform** and **GitHub Actions** to provision hardened, cost-optimized Amazon S3 storage on AWS (`ap-southeast-2`).

---

## Architecture Overview

```mermaid
flowchart LR
    Dev[Engineer Push / PR] --> GHA[GitHub Actions CI<br/>fmt & validate]
    Dev --> TF[Terraform IaC<br/>versions / variables / main / outputs]
    TF --> KMS[AWS KMS CMK<br/>Auto-Rotation Enabled]
    TF --> S3[Amazon S3 Bucket<br/>Versioning + Public Access Blocked]
    KMS -.->|SSE-KMS + Bucket Key| S3
    S3 --> TLS[Bucket Policy<br/>Deny Non-TLS HTTP]
    S3 --> FinOps[Lifecycle Policy<br/>30d Standard-IA → 90d Glacier IR]