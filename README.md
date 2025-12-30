# AWS Autoscaling EC2s Web Server Deployment with Terraform

This project deploys a secure three tier web server on AWS using Terraform. It sets up a custom VPC, public subnets, internet gateway, security groups, launch template and an auto scaling group.

![image](Three-tier-web-server.png)

___

## Prerequisites

* [Terraform](https://developer.hashicorp.com/terraform/downloads) installed.
* [AWS CLI](https://aws.amazon.com/cli/) installed and configured with your credentials (`aws configure`).

* The 'terraform.tfvars' file. You must make a file to contain all variables. Here is an example file:

```rb
region = "us-east-1"
cidr = "10.10.0.0/16"

public_subnet_octets = {
  "public_a" = 1
  "public_b" = 2
  "public_c" = 3
}
private_subnet_octets = {
    "private_a" = 101
    "private_b" = 102
    "private_c" = 103
}
```

---

## 1. Create the Key Pair (Important)

Before running Terraform, you must create the SSH key pair using the AWS CLI. This command creates the key in AWS and saves the private key (`.pem`) to your local machine.

Run this in your terminal:

```bash
aws ec2 create-key-pair \
  --key-name my-ec2-key \
  --query 'KeyMaterial' \
  --output text > my-ec2-key.pem
```

---

## 2. Deploy Infrastructure

Initialize the Terraform project to download the necessary providers:

```bash
terraform init
```

Preview the resources that will be created:

```bash
terraform plan
```

Apply the configuration to create the infrastructure:

```bash
terraform apply
```

*Type `yes` when prompted to confirm.*

---

## 3. Access the Server

Once the deployment finishes, Terraform will output the public IP address of your instance (defined in `99-output.tf`).



* **To view the website:**
Open the `website_url` provided in the Terraform outputs in your browser.

* **To SSH into the instance:**
Replace `<PUBLIC_IP>` with the IP address from the output.

```bash
ssh -i "my-ec2-key.pem" ec2-user@<PUBLIC_IP>
```

---

## 4. Cleanup

To destroy all resources created by this project and avoid costs:

```bash
terraform destroy
```

**Optional:** Delete the key pair from AWS and remove the local file:

```bash
aws ec2 delete-key-pair --key-name my-ec2-key
rm my-ec2-key.pem
```
