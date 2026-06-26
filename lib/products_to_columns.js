/*
const pivoted = Object.keys(trgtProducts.value[0]).map(key => {
  const row = { property: key, selected: 0 };
  trgtProducts.value.forEach((item, index) => {
    row[`Site_${index + 1}`] = item[key] ?? null;
  });
  return row;
})
*/
function codeToName(code) {
  if (attributes.value != null) {
    let codeNamePair = attributes.value.find(e => e.code == code);
    return codeNamePair ? codeNamePair.name : code;
  } else {
    return code;
  }
}
  
const uniqueProperties = new Set(); // To store unique properties
trgtProducts.value.forEach(product => {
  Object.keys(product).forEach(key => uniqueProperties.add(key));
});

const pivoted = Array.from(uniqueProperties).map(key => {
  const row = { property: key, property_name: codeToName(key), selected: 0 };
  trgtProducts.value.forEach((item, index) => {
    row[`Site_${index + 1}`] = item[key] ?? null;
  });
  return row;
});

products.setValue(pivoted.filter(e => !["source", /*"SK"*/ "category_ids", "status", "result", "error", "message", "type", "is_custom_prompt", "is_mp_product", "link_url", "mp_product_url", "seller_name", "status_last_change_date", "mp_product_id", "mp_product_sku", "brand"].includes(e.property))); // skip reserved properties

// console.log(pivoted);