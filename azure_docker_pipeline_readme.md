# Automated Docker Deployment Pipeline on Azure VM using Terraform

## Project Overview

This project provisions a complete Azure infrastructure using Terraform and deploys Docker containers on a Linux Virtual Machine.

The project demonstrates:

- Infrastructure as Code (IaC)
- Azure networking concepts
- Linux VM provisioning
- SSH authentication
- Docker installation
- Container deployment
- Cloud networking and security

---

# Architecture

```text
GitHub Repository
        ↓
Terraform
        ↓
Azure Resource Group (existing)
        ↓
Virtual Network
        ↓
Subnet
        ↓
Network Security Group
        ↓
Public IP
        ↓
Network Interface (NIC)
        ↓
Linux Virtual Machine
        ↓
Docker Engine
        ↓
Containerized Application
```

---

# Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning |
| Azure Cloud | Cloud infrastructure |
| Ubuntu Linux | VM operating system |
| Docker | Container runtime |
| GitHub | Version control |
| SSH | Secure remote access |

---

# Prerequisites

Install the following:

- Azure CLI
- Terraform
- Git
- VS Code
- Git Bash or WSL

---

# Step 1 — Azure Login

Login to Azure:

```bash
az login
```

Verify active subscription:

```bash
az account show
```

Example Output:

```json
{
  "name": "RnD",
  "id": "subscription-id"
}
```

---

# Step 2 — Create Project Structure

```text
azure-docker-pipeline/
│
├── terraform/
│   ├── provider.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── .gitignore
│
├── app/
│
└── .github/
```

---

# Step 3 — Configure Terraform Provider

File: `provider.tf`

Configured:

- Terraform block
- AzureRM provider
- Azure subscription ID

Initialize Terraform:

```bash
terraform init
```

---

# Step 4 — Use Existing Azure Resource Group

Used Terraform data source to reference existing Azure Resource Group:

```text
Resource Group Name: devops_learning
```

Commands used:

```bash
terraform validate
terraform plan
```

---

# Step 5 — Create Virtual Network (VNet)

Created Azure Virtual Network:

- Address Space: `10.0.0.0/16`
- Resource Group: `devops_learning`

Terraform Resource:

```text
azurerm_virtual_network
```

---

# Step 6 — Create Subnet

Created subnet inside VNet:

- Subnet CIDR: `10.0.1.0/24`

Terraform Resource:

```text
azurerm_subnet
```

---

# Step 7 — Create Network Security Group (NSG)

Created NSG with inbound rules:

| Port | Purpose |
|---|---|
| 22 | SSH |
| 80 | HTTP |

Terraform Resource:

```text
azurerm_network_security_group
```

Associated NSG with subnet using:

```text
azurerm_subnet_network_security_group_association
```

---

# Step 8 — Create Public IP

Created Static Public IP for internet access.

Terraform Resource:

```text
azurerm_public_ip
```

---

# Step 9 — Create Network Interface (NIC)

Created NIC connected to:

- Subnet
- Public IP

Terraform Resource:

```text
azurerm_network_interface
```

NIC handles:

- Private IP
- Public IP mapping
- Network connectivity

---

# Step 10 — Generate SSH Keys

Generate SSH key pair:

```bash
ssh-keygen
```

Generated files:

```text
~/.ssh/id_ed25519
~/.ssh/id_ed25519.pub
```

---

# Step 11 — Create Linux Virtual Machine

Created Ubuntu Linux VM using Terraform.

VM Configuration:

| Property | Value |
|---|---|
| VM Size | Standard_B1s |
| OS | Ubuntu 22.04 |
| Authentication | SSH Key |

Terraform Resource:

```text
azurerm_linux_virtual_machine
```

---

# Step 12 — Validate and Plan Terraform

Validate Terraform syntax:

```bash
terraform validate
```

Preview infrastructure changes:

```bash
terraform plan
```

---

# Step 13 — Apply Terraform Infrastructure

Deploy infrastructure:

```bash
terraform apply
```

Approve deployment:

```text
yes
```

Terraform created:

- VNet
- Subnet
- NSG
- Public IP
- NIC
- Linux VM

---

# Step 14 — SSH into Azure VM

SSH into VM using private key:

```bash
ssh -i ~/.ssh/id_ed25519 azureuser@<PUBLIC_IP>
```

Example:

```bash
ssh -i ~/.ssh/id_ed25519 azureuser@13.71.xx.xx
```

---

# Step 15 — Update Ubuntu Packages

Inside VM:

```bash
sudo apt update
```

---

# Step 16 — Install Docker

Install Docker Engine:

```bash
sudo apt install docker.io -y
```

---

# Step 17 — Start Docker Service

Start Docker:

```bash
sudo systemctl start docker
```

Enable Docker at boot:

```bash
sudo systemctl enable docker
```

Verify Docker status:

```bash
sudo systemctl status docker
```

Expected:

```text
active (running)
```

---

# Step 18 — Configure Docker Permissions

Add current user to Docker group:

```bash
sudo usermod -aG docker $USER
```

Reload group membership:

```bash
newgrp docker
```

Verify Docker access:

```bash
docker ps
```

---

# Step 19 — Deploy First Docker Container

Run NGINX container:

```bash
docker run -d -p 80:80 nginx
```

Explanation:

| Option | Meaning |
|---|---|
| -d | Detached mode |
| -p 80:80 | Port mapping |
| nginx | Docker image |

---

# Step 20 — Verify Running Containers

Check running containers:

```bash
docker ps
```

Expected:

```text
nginx container running
```

---

# Step 21 — Access Application in Browser

Open browser:

```text
http://<PUBLIC_IP>
```

Expected:

```text
Welcome to nginx!
```

---

# Important Concepts Learned

## Infrastructure as Code

Provisioning cloud infrastructure using Terraform.

---

## Terraform Dependency Graph

Terraform automatically understood:

```text
VNet → Subnet → NIC → VM
```

---

## Azure Networking

Learned:

- VNet
- Subnet
- Public IP
- NSG
- NIC

---

## SSH Authentication

Used public/private key authentication instead of passwords.

---

## Docker Containerization

Ran containerized application inside cloud VM.

---

# Commands Summary

## Terraform Commands

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## Azure Commands

```bash
az login
az account show
```

## SSH Commands

```bash
ssh-keygen
ssh -i ~/.ssh/id_ed25519 azureuser@<PUBLIC_IP>
```

## Docker Commands

```bash
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
docker ps
docker run -d -p 80:80 nginx
```

---

# Future Improvements

Planned next steps:

- Dockerfile creation
- Custom application deployment
- Docker Hub integration
- GitHub Actions CI/CD pipeline
- Automated container redeployment
- Terraform remote backend
- Modular Terraform structure

---

# Final Outcome

Successfully built:

```text
Terraform Infrastructure
        ↓
Azure Cloud Networking
        ↓
Linux Virtual Machine
        ↓
Docker Runtime
        ↓
Containerized Application Deployment
```

This project demonstrates foundational DevOps and Cloud Engineering skills using Terraform, Azure, Linux, Docker, and Infrastructure as Code principles.

