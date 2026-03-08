terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.33.0"
        }
    }
    # here i am going to use remote state
    backend "s3" {
        bucket = "remote-state-pmpkdev"
        key = "roboshop-dev-sg-rules"
        region = "us-east-1"
        encrypt = true
        use_lockfile = true
    }
}

provider "aws" { 
    region = "us-east-1"
}