<GlobalFunctions>
  <SqlQueryUnified
    id="NSA_Shopify_Inventory_products_get"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="nsa_shopify_inventory_get"
    playgroundQueryUuid="b825e4b8-d3ba-485f-83e9-ed08862679cc"
    query={include("./lib/NSA_Shopify_Inventory_products_get.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <JavascriptQuery
    id="exportFile"
    notificationDuration={4.5}
    query={include("./lib/exportFile.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
</GlobalFunctions>
