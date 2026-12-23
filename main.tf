# 1. Define the required provider
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

# 2. Input variable
variable "greeting" {
  type    = string
  default = "Hello from Terraform!"
}

# 3. Resource to create a local text file
resource "local_file" "demo" {
  filename = "${path.module}/hello.txt"
  content  = var.greeting
}

# 4. Output the created file path
output "created_file" {
  value = local_file.demo.filename
}
