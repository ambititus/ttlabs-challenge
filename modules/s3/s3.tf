

resource "aws_s3_bucket" "example" {
  for_each  = var.s3_buckets 
  #bucket = "${random_pet.this.id}-${each.value}"
  #bucket = "charming-gnat-${each.value}"
  bucket = "${var.random_pet}-${each.value}"
}

resource "aws_s3_object" "object" {
  for_each  = var.s3_buckets 
  bucket = aws_s3_bucket.example[each.key].id
  key    = var.s3_base_object
}