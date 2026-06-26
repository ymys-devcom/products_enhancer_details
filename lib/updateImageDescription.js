let _products = trgtProducts.value;
let _newProduct = _products.find(e => e.SK == "new");
let _images = _newProduct.alt_images;

if (_newProduct && _images && imageTitleIndex.value >= 0) {
  const index = _products.indexOf(_newProduct);
  _images[imageTitleIndex.value].Description = txtNewTitle.value;
  _newProduct.alt_images = _images;
  
  _products[index] = _newProduct;
  imageTitleIndex.setValue(null);
  //console.log("_products");
  await newProduct.setValue(_newProduct);
  await trgtProducts.setValue(_products);
  modalImageTitle.hide();

  products_to_columns.trigger();
  //console.log("finish");
}