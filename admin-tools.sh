#!/usr/bin/env bash
#
# Script d'installation multi-distribution
# Installe : wget, curl, git, codium, terraform, ansible, helm, k9s, kubectl
# Conçu pour bootstrap un environnement de développement / DevOps
#
# Usage :
#   sudo ./install_tools.sh
#

set -euo pipefail

##############################################
# Vérification des privilèges root
##############################################
if [[ $EUID -ne 0 ]]; then
    echo "❌ Ce script doit être exécuté avec les privilèges root."
    exit 1
fi

##############################################
# Détection de la distribution Linux
##############################################
if [[ -f /etc/os-release ]]; then
    . /etc/os-release
    DISTRO=$ID
    VERSION=$VERSION_ID
else
    echo "❌ Impossible de détecter la distribution (/etc/os-release introuvable)."
    exit 1
fi

echo "➡️ Distribution détectée : $DISTRO ($VERSION)"

##############################################
# Installation des prérequis système
##############################################
install_packages() {
    echo "📦 Installation des dépendances système de base..."

    case "$DISTRO" in
        ubuntu|debian)
            apt update -y
            apt install -y wget curl git software-properties-common gnupg lsb-release
            ;;
        centos|rhel|rocky|almalinux)
            yum install -y wget curl git epel-release
            ;;
        fedora)
            dnf install -y wget curl git
            ;;
        arch)
            pacman -Sy --noconfirm wget curl git
            ;;
        *)
            echo "❌ Distribution non supportée : $DISTRO"
            exit 1
            ;;
    esac
}

##############################################
# Installation de VSCodium
##############################################
install_codium() {
    echo "🛠 Installation de VSCodium..."

    case "$DISTRO" in
        ubuntu|debian)
            wget -qO - https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg \
                | gpg --dearmor > /usr/share/keyrings/vscodium-archive-keyring.gpg

            echo "deb [signed-by=/usr/share/keyrings/vscodium-archive-keyring.gpg] \
                https://download.vscodium.com/debs vscodium main" \
                > /etc/apt/sources.list.d/vscodium.list

            apt update -y
            apt install -y codium
            ;;
        
        centos|rhel|rocky|almalinux)
            rpm --import https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg
            CODIUM_RPM="codium-1.87.3-1.el8.x86_64.rpm"
            wget https://github.com/VSCodium/vscodium/releases/download/1.87.3/$CODIUM_RPM
            rpm -i $CODIUM_RPM
            rm -f $CODIUM_RPM
            ;;
        
        fedora)
            dnf install -y codium
            ;;
        
        arch)
            pacman -Sy --noconfirm codium
            ;;
    esac
}

##############################################
# Installation de Terraform (binaire HashiCorp)
##############################################
install_terraform() {
    echo "🛠 Installation de Terraform..."

    TERRAFORM_VERSION="1.6.3"
    TMPFILE="/tmp/terraform.zip"

    wget -O "$TMPFILE" \
        "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip"

    unzip -o "$TMPFILE" -d /usr/local/bin
    rm -f "$TMPFILE"
}

##############################################
# Installation d'Ansible
##############################################
install_ansible() {
    echo "🛠 Installation d'Ansible..."

    case "$DISTRO" in
        ubuntu|debian)
            apt install -y ansible
            ;;
        centos|rhel|rocky|almalinux)
            yum install -y ansible
            ;;
        fedora)
            dnf install -y ansible
            ;;
        arch)
            pacman -Sy --noconfirm ansible
            ;;
    esac
}

##############################################
# Installation de Helm (binaire officiel)
##############################################
install_helm() {
    echo "🛠 Installation de Helm..."

    HELM_VERSION="v3.17.0"
    TMPFILE="/tmp/helm.tar.gz"

    wget -O "$TMPFILE" "https://get.helm.sh/helm-${HELM_VERSION}-linux-amd64.tar.gz"

    tar -zxvf "$TMPFILE" -C /tmp >/dev/null
    mv /tmp/linux-amd64/helm /usr/local/bin/helm

    rm -rf "$TMPFILE" /tmp/linux-amd64
}

##############################################
# Installation de K9s (binaire officiel)
##############################################
install_k9s() {
    echo "🛠 Installation de K9s..."

    K9S_VERSION="v0.27.5"
    TMPFILE="/tmp/k9s.tar.gz"

    wget -O "$TMPFILE" \
        "https://github.com/derailed/k9s/releases/download/${K9S_VERSION}/k9s_Linux_x86_64.tar.gz"

    tar -zxvf "$TMPFILE" -C /tmp >/dev/null
    mv /tmp/k9s /usr/local/bin/k9s

    rm -f "$TMPFILE"
}

##############################################
# Installation kubectl (stable officiel)
##############################################
install_kubectl() {
    echo "🛠 Installation de kubectl..."

    KUBECTL_VERSION=$(curl -Ls https://dl.k8s.io/release/stable.txt)

    wget -O /usr/local/bin/kubectl \
        "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"

    chmod +x /usr/local/bin/kubectl
}

##############################################
# Exécution principale
##############################################
main() {
    echo "🚀 Début de l’installation des outils…"
    
    install_packages
    install_codium
    install_terraform
    install_ansible
    install_helm
    install_k9s
    install_kubectl

    echo "✅ Installation terminée avec succès !"
}

main
