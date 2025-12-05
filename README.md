# CI/CD Infrastructure on Azure

This Terraform project provisions a CI/CD infrastructure on Azure, consisting of two dedicated Virtual Machines and an AKS cluster.

## Architecture

### 1. Jenkins VM (`jenkins-hr-prod`)
- **Role**: CI Server
- **OS**: Ubuntu 22.04 LTS
- **Software**:
  - Jenkins (Port 8080)
  - Trivy (Security Scanner)
  - Azure CLI
  - Kubectl
  - Docker

### 2. Tools VM (`sonar-nexus-hr-prod`)
- **Role**: Code Quality & Artifact Repository
- **OS**: Ubuntu 22.04 LTS
- **Software**:
  - SonarQube (Port 9000)
  - Nexus (Port 8081)
  - Docker

### 3. Kubernetes Cluster
- **Resource**: Azure Kubernetes Service (AKS)
- **Role**: Application Deployment Target

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) installed.
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) installed and logged in (`az login`).
- SSH Public Key available (path defined in `variables.tf`).

## Deployment

1.  **Initialize Terraform**:
    ```bash
    terraform init
    ```

2.  **Validate Configuration**:
    ```bash
    terraform validate
    ```

3.  **Plan Deployment**:
    ```bash
    terraform plan
    ```

4.  **Apply Changes**:
    ```bash
    terraform apply
    ```

## Accessing Services

After deployment, Terraform will output the public IPs of the VMs.

- **Jenkins**: `http://<jenkins_server_ip>:8080`
- **SonarQube**: `http://<tools_server_ip>:9000`
- **Nexus**: `http://<tools_server_ip>:8081`

## Configuration

- **VM Size**: Configurable via `cicd_vm_size` variable.
- **Admin User**: Configurable via `admin_username` variable.
