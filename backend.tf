terraform {
  backend "s3" {
    bucket         = "tf-state-lab3-polishchuk-oleksandr-12"
    key            = "env/dev/var-12.tfstate" # Згідно з твоїм варіантом 
    region         = "eu-central-1"
    encrypt        = true
  }
}