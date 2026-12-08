# terraform {
#   backend "azurerm" {
# Set ARM_ACCESS_KEY in the environment; do not store it here.
#     storage_account_name = "techwithbsk"                                 # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
#     container_name       = "tfstate"                                  # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
#     key                  = "prod.terraform.tfstate"                   # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
#   }
# }