# Bootstrap DevOps Toolchain Installer

## 📄 Description

This script provides a complete, consistent, and reproducible toolchain
setup for any workstation or server involved in developing or operating
Kubernetes infrastructures.\
It automatically detects the Linux distribution, installs essential
system dependencies, and deploys all required DevOps tooling.

The installer supports multiple distribution families (Debian/Ubuntu,
RHEL/CentOS/AlmaLinux/Rocky, Fedora, Arch Linux) and relies on official
binaries to ensure stable, predictable behavior across environments.

------------------------------------------------------------------------

## 🚀 Features

-   Automatic Linux distribution detection\
-   Installation of core system dependencies (wget, curl, git...)\
-   Deployment of the VSCodium development environment\
-   Installation of key infrastructure tools:
    -   **Terraform** --- Infrastructure as Code\
    -   **Ansible** --- Automation & configuration\
    -   **kubectl** --- Official Kubernetes CLI\
    -   **Helm** --- Kubernetes package manager\
    -   **K9s** --- TUI for Kubernetes clusters\
-   Direct binary downloads via `wget` for maximum stability and
    portability\
-   Works on minimal or freshly provisioned systems

------------------------------------------------------------------------

## 🎯 Purpose

This script serves as a universal bootstrap entrypoint to automatically
prepare a machine for:

-   Developing the **Project-Deploy-k8s** environment\
-   Administering a Kubernetes cluster\
-   Running DevOps workflows requiring Terraform, Ansible, Helm, and
    kubectl

It provides a ready-to-use, consistent, and reproducible setup across
all major Linux distributions.
