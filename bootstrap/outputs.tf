output "state_bucket_name" {
    description = "Nombre del bucket S3 para el estado remoto de OpenTofu"
    value = aws_s3_bucket.tf_state.bucket
}