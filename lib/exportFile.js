const masterData = fileUpload.parsedValue[0] || {};
// console.log(masterData);

if (!Array.isArray(masterData) || masterData.length === 0) {
  utils.showNotification({
    title: "Missing Data",
    description: "Please upload the full product CSV first.",
    notificationType: "error"
  });
  return;
}

const updatedRows = tableStock.data || [];

masterData.forEach(row => 
  row.NSA = updatedRows.find(e => e.MPN == row.SKU) != null ? updatedRows.find(e => e.MPN == row.SKU).FREE_STOCK : 0
);

// console.log(masterData);

/*const rawMasterData = localStorage.values.fullProductList || {};
const masterData = Array.isArray(rawMasterData) ? rawMasterData.flat() : (rawMasterData.data || Object.values(rawMasterData).flat() || []);

const updatedRows = tableStock.data || [];

if (!Array.isArray(masterData) || masterData.length === 0) {
  utils.showNotification({
    title: "Missing Data",
    description: "Please upload the full product CSV first.",
    notificationType: "error"
  });
  return;
}

const updatedMap = {};
updatedRows.forEach(row => {
  const handle = row.Handle || row.handle || row.MPN || row.PYNUM_ || row.PYN || ""; 
  updatedMap[handle] = {
    SKU: row.SKU || row.MPN || "",
    NSA: row.freestock_ || row.Freestock || row["Air Venturi"] || row["Free Stock"] || row["Inventory"] || 0
  };
});

console.log("Raw MasterData:", JSON.stringify(rawMasterData, null, 2));
console.log("masterData length:", masterData.length);
console.log("masterData sample with all keys:", masterData.slice(0, 5).map(row => {
  const keys = Object.keys(row).filter(k => k.match(/Handle|SKU|NSA|Option\d|Name|Value|MPN|PYN/i));
  return { ...Object.fromEntries(keys.map(k => [k, row[k]])) };
}));
console.log("updatedRows length:", updatedRows.length);
console.log("updatedRows sample with all keys:", updatedRows.map(row => {
  const keys = Object.keys(row).filter(k => k.match(/Handle|SKU|NSA|freestock_|Option\d|Name|Value|MPN|PYN/i));
  return { ...Object.fromEntries(keys.map(k => [k, row[k]])) };
}));

const finalExport = masterData.map((row, index) => {
  const handle = row.Handle || row.handle || row.MPN || row.PYNUM_  || row.PYN || ""; 
  let updated = updatedMap[handle] || {};
 
  if (!updated.NSA && updatedRows.length > 0) {
    const fallbackIndex = index % updatedRows.length;
    updated = updatedMap[updatedRows[fallbackIndex].Handle || updatedRows[fallbackIndex].MPN || updatedRows[fallbackIndex].PYN || ""] || { SKU: row.MPN || "Unknown SKU", NSA: row.Freestock || 0 };
  }
  const sku = updated.SKU || row.MPN || row.SKU || "Unknown SKU";
  return {
    Handle: handle,
    Title: row.Title || "",
    "Option1 Name": row["Option1 Name"] || row.Option1 || "",
    "Option1 Value": row["Option1 Value"] || "",
    "Option 2 Name": row["Option2 Name"] || row.Option2 || "",
    "Option2 Value": row["Option2 Value"] || "",
    "Option3 Name": row["Option3 Name"] || row.Option3 || "",
    "Option3 Value": row["Option3 Value"] || "",
    SKU: (sku) || "", 
    "HS Code": row["HS Code"] || "",
    COO: row.COO || "",
    NSA: updated.NSA ?? row.Freestock ?? 0 
  };
});

const mpn250Match = finalExport.find(row => row.Handle === "250S-38.5-200" || row.SKU === "250S-38.5-200");
console.log("Match for MPN 250S-38.5-200:", mpn250Match ? { Handle: mpn250Match.Handle, SKU: mpn250Match.SKU, NSA: mpn250Match.NSA } : "Not found");

console.log("Final Export with Indices:", finalExport.map((row, idx) => ({ index: idx, Handle: row.Handle, SKU: row.SKU, NSA: row.NSA })));
console.log("Final Export Length:", finalExport.length);
console.log("Final Export Sample:", finalExport.slice(0, 5).map(row => ({
  Handle: row.Handle,
  SKU: row.SKU,
  NSA: row.NSA,
  "Option1 Name": row["Option1 Name"],
  "Option 2 Name": row["Option 2 Name"],
  "Option3 Name": row["Option3 Name"]
})));

const now = new Date();
const yyyy = now.getFullYear();
const MM = String(now.getMonth() + 1).padStart(2, '0');
const dd = String(now.getDate()).padStart(2, '0');
const HH = String(now.getHours()).padStart(2, '0');
const mm = String(now.getMinutes()).padStart(2, '0');
const timestamp = `${yyyy}${MM}${dd}${HH}${mm}`;
const filename = `${timestamp}_Shopify-AvailableQty`;
*/

const dateformat = moment().format("YYYYMMDD_HHmm");

utils.exportData(masterData, dateformat + "_Shopify-AvailableQty", "csv");