terraform {
    backend "s3" {
        bucket = "vpc-2026"
        key = "vpc/terraform.tfstate"
        region = "us-east-1"
        dynamodb_table = "dynamodb"
    }
}

provider "aws" {
    region = "us-east-1"
}

resource "aws_vpc" "vpc1" {
    cidr_block = "10.0.0.0/16"
    instance_tenancy = "default"
    tags = {
        Name = "test-vpc"
    }
}

resource "aws_subnet" "subnet01" {
    vpc_id = aws_vpc.vpc1.id
    cidr_block = "10.0.0.0/24"
    map_public_ip_on_launch = "true"
    availability_zone = "us-east-1a"
    tags = {
        Name = "public-subnet"
    }
}

resource "aws_internet_gateway" "gw" {
    vpc_id = aws_vpc.vpc1.id
    tags = {
        Name = "public-gw"
    }
}
