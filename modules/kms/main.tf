resource "aws_kms_key" "gladieks_key" {
  description             = "KMS key for Project GLADIEKS"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name        = "${var.project_name}-master-key"
    Environment = var.environment
  }
}

resource "aws_kms_alias" "gladieks_key_alias" {
  name          = "alias/${var.project_name}-kms-key"
  target_key_id = aws_kms_key.gladieks_key.key_id
}
