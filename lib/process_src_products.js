// console.log(Object.keys(srcProducts.value[0]));
// initial sorting:
if (srcProducts.value == null || srcProducts.value == undefined || srcProducts.value.length == 0) {
  return;
}

var newValue = srcProducts.value.find(e => e.SK == "new");
const currentValue = srcProducts.value.find(e => e.SK == "pyramyd");
const aiValue = srcProducts.value.find(e => e.SK == "openai");

if (newValue == null) {
  // copy from current
  if (aiValue != null) {
    newValue = Object.assign({}, aiValue);
  } else if(currentValue != null) {
    newValue = Object.assign({}, currentValue);
  }
  newValue.SK = "new";
}
// set values from original product
if (newValue != null) {
  newValue.category_ids = currentValue.category_ids;
  if ((newValue.sku == undefined || newValue.sku == null) && currentValue.sku != undefined) {
    newValue.sku = currentValue.sku;
  }
  if (currentValue.mpn != undefined) {
    newValue.mpn = currentValue.mpn;    
  }
  if (currentValue.is_mp_product != undefined) {
    newValue.is_mp_product = currentValue.is_mp_product;    
  }
  if (currentValue.mp_product_id != undefined) {
    newValue.mp_product_id = currentValue.mp_product_id;    
  }
  if (currentValue.mp_product_sku != undefined) {
    newValue.mp_product_sku = currentValue.mp_product_sku;
  }
  if (currentValue.mp_product_url != undefined) {
    newValue.mp_product_url = currentValue.mp_product_url;
  }
  if (currentValue.price != undefined) {
    newValue.price = currentValue.price;    
  }
  if (currentValue.effective_price != undefined) {
    newValue.effective_price = currentValue.effective_price;    
  }
  if (newValue.main_image == undefined || newValue.main_image == null || (typeof newValue.main_image == "object" && newValue.main_image.Image == undefined)) {
    var copyMain = null;
    if (currentValue.main_image != undefined) {
      copyMain = Object.assign({}, currentValue.main_image);
    } else if (aiValue != null && aiValue.main_image != undefined) {
      copyMain = Object.assign({}, aiValue.main_image);
    }
    newValue.main_image = copyMain;//currentValue.main_image;
  }
  if (newValue.alt_images == undefined || newValue.alt_images == null || newValue.alt_images.length == 0) {
    if (currentValue.alt_images != undefined) {
      newValue.alt_images = currentValue.alt_images.map( img => Object.assign({}, img));
    } else if (aiValue != null && currentValue.alt_images != undefined && currentValue.alt_images != null) {
      newValue.alt_images = currentValue.alt_images.concat(aiValue.alt_images).map( img => Object.assign({}, img));
    }
  }
}

var processingArray = [];
processingArray.push(newValue);
processingArray.push(currentValue);
if (aiValue != null) {
  processingArray.push(aiValue); 
}
if (srcProducts.value.length > 1) {
  processingArray = processingArray.concat(srcProducts.value.filter(e => !["new", "pyramyd", "openai"].includes(e.SK)));
}
/*/ dev copy
processingArray.push(newValue);
processingArray.push(currentValue);
processingArray.push(aiValue); 
*/// dev copy \\

newProduct.setValue(newValue);
currentProduct.setValue(currentValue);
trgtProducts.setValue(processingArray);
// console.log(processingArray);
/*const pivoted = Object.keys(srcProducts.value[0]).map(key => ({
  property: key,
  values: srcProducts.value.map(item => item[key] ?? null)
}));

const pivoted = Object.keys(srcProducts.value[0]).map(key => {
  const row = { property: key };
  srcProducts.value.forEach((item, index) => {
    row[`value_${index + 1}`] = item[key] ?? null;
  });
  return row;
});
*/

products_to_columns.trigger();

/*
const pivoted = Object.keys(processingArray[0]).map(key => {
  const row = { property: key, selected: 0 };
  processingArray.forEach((item, index) => {
    row[`Site_${index + 1}`] = item[key] ?? null;
  });
  return row;
})

products.setValue(pivoted);
//table_products.();

console.log(pivoted);
*/
