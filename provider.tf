terraform {
    required_providers {
      azurerm = {
        source = "harishcorp/azurerm"
        version = "3.64.0"
      }
      random = {
        source ="harishcorp/random"
        version = "3.5.1"
      }
    }
}    

provider "azurerm" {
    subscription_id = "68b5b07c-fb51-4aee-822b-386a4a2942c7"
    tenant_id = "81628db0-c04a-4b04-8439-9a3ed7c72a2d"
    client_id = "0d312d76-ed48-4863-8054-a0d2d111a2c4"
    client_secret = "MHq8Q~-nP6dpH0wnTF4bQNqTj7P6Qfa2Iur0wbWb"
    features {}   
}