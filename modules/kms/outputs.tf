output "kms_key_arn" {
  description = "ARN of the GLADIEKS KMS key"
  value       = aws_kms_key.gladieks_key.arn
}

output "kms_key_id" {
  description = "ID of the GLADIEKS KMS key"
  value       = aws_kms_key.gladieks_key.key_id
}