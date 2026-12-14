resource "aws_s3_bucket" "data" {
  bucket = "kics-minimal-demo-bucket"
  acl    = "public-read-write"
}

resource "aws_security_group" "open" {
  name = "open-sg"
  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "db" {
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  allocated_storage   = 10
  username            = "admin"
  password            = "Passw0rd123!"
  publicly_accessible = true
  storage_encrypted   = false
}
