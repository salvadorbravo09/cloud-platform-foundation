data "aws_caller_identity" "current" {}

# Crea el bucket de S3 fisico donde OpenTofu guardara el archivo .tfstate de nuestra red y demas recursos
resource "aws_s3_bucket" "tf_state" {
    bucket = "tfstate-platform-${data.aws_caller_identity.current.account_id}"

    lifecycle {
        prevent_destroy = true
    }
}

# Activa el historial de versiones en S3. Cada vez que se haga un cambio en el archivo .tfstate
# se guardara una version anterior del mismo .tfstate
resource "aws_s3_bucket_versioning" "tf_state" {
    bucket = aws_s3_bucket.tf_state.id

    versioning_configuration {
        status = "Enabled"
    }
}

# Encripta en reposo todos los archivos de estado (pueden contener secretos o contraseñas generadas)
resource "aws_s3_bucket_server_side_encryption_configuration" "tf_state" {
    bucket = aws_s3_bucket.tf_state.id

    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm = "AES256"
        }
    }
}

# Bloquea cualquier acceso público accidental al bucket de estado
resource "aws_s3_bucket_public_access_block" "tf_state" {
    bucket = aws_s3_bucket.tf_state.id

    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}