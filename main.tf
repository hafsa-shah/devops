resource "azurerm_resource_group" "myrg90" {
  name     = "cloudrg12"
  location = "West us"

}
resource "azurerm_storage_account" "mynamed1" {
  name                     = "storage23v2"
  location                 = azurerm_resource_group.myrg90.location
  resource_group_name      = azurerm_resource_group.myrg90.name
  account_tier             = "Standard"
  account_replication_type = "LRS"

}
resource "azurerm_storage_container" "mystore1" {
  name                  = "blobbeauty1"
  storage_account_id    = azurerm_storage_account.mynamed1.id
  container_access_type = "blob"
}
