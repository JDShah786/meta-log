// Azure mirror of Meta Log: a learning project. GitHub Pages stays the live app.
// Creates a resource group and a Free Static Web App in it. Nothing here costs money: the
// Free plan is $0, and the Azure free account can't be charged unless upgraded (it never is).
// Deploy: az deployment sub create --location eastus2 --template-file infra/main.bicep
targetScope = 'subscription'

@description('Region for the resource group and the app. Static Web Apps serves the files worldwide, so this barely matters.')
param location string = 'eastus2'

resource group 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-meta-log'
  location: location
}

// A resource group's contents need a module: this file works at subscription level.
module site 'staticSite.bicep' = {
  scope: group
  params: {
    location: location
  }
}

output url string = 'https://${site.outputs.hostname}'
