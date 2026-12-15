output "s3_bucket_name" {
  description = "Provisioned CloudVault S3 bucket name."
  value       = aws_s3_bucket.vault.id
}

output "s3_bucket_arn" {
  description = "ARN of the CloudVault S3 bucket."
  value       = aws_s3_bucket.vault.arn
}

output "kms_key_arn" {
  description = "ARN of the KMS CMK encrypting CloudVault objects."
  value       = aws_kms_key.cloudvault.arn
}
