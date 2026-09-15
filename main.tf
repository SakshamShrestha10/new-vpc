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

resource "aws_route_table" "rt-gw" {
    vpc_id = aws_vpc.vpc1.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.gw.id
    }
    tags = {
        Name = "public-rt"
    }
}

resource "aws_route_table_association" "rt-subnet" {
    subnet_id = aws_subnet.subnet01.id
    route_table_id = aws_route_table.rt-gw.id
}
