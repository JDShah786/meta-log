// The Static Web App itself, on the Free plan. Its files arrive from GitHub Actions
// (.github/workflows/azure.yml), so it isn't linked to the repo here.
param location string

resource site 'Microsoft.Web/staticSites@2024-04-01' = {
  name: 'swa-meta-log'
  location: location
  // Free only: Hamid's Azure must cost $0, ever.
  sku: {
    name: 'Free'
    tier: 'Free'
  }
  properties: {}
}

output hostname string = site.properties.defaultHostname
