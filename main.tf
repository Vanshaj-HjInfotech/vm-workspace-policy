terraform {
  required_version = ">=1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }

  }

  backend "remote" {
    hostname = "app.terraform.io"
    organization = "VA-Terraform-2025"

    workspaces {
      name = "storage-workspace"
    }
  }

  # cloud {
  #   organization = "VA-Terraform-2025"

  #   workspaces {
  #     name = "vanshtest-1"
  #   }
  # }

}

provider "azurerm" {
  features {}
}


resource "azurerm_resource_group" "example" {
  location = var.location
  name     = "rg-test-eu-001"
}

module VM {
    source = "./module"
    location = var.location
    rg_name = azurerm_resource_group.example.name
    admin_username = var.admin_username
    admin_password = var.admin_password
}
