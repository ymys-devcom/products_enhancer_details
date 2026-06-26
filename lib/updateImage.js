function addSuffixToFilenameRegex(filename, suffix) {
  // Matches the last dot and everything after it (the extension)
  //return filename.replace(/(\.[^.]+)$/, suffix + '$1');
  if (suffix.trim() == "") {
    return filename;
  }

// 1. Separate the name and the extension
    let baseName = filename;
    let extension = '';
    const lastDotIndex = filename.lastIndexOf('.');

    // Check if a dot exists and is not the very first character (which might be a hidden file)
    if (lastDotIndex > 0) {
        baseName = filename.substring(0, lastDotIndex);
        extension = filename.substring(lastDotIndex); // Includes the dot, e.g., '.pdf'
    }

    // 2. Remove any existing previous suffix from the baseName
    // This RegEx looks for date/time format preceded by an underscore such as: _YYYYMMDDHHMMSS.
    const suffixRegex = /_(?:[0-9]{14})$/; 
    // /[-_](?:[0-9]{8}|[0-9]{10}|[0-9]{12}|[0-9]{14})[-_]?[0-9]*$/;
    
    // Attempt to remove the old suffix if it exists
    const cleanBaseName = baseName.replace(suffixRegex, '');

    // 3. Construct the new filename
    return cleanBaseName + '_' + suffix + extension;  
}

var host = urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ?
  "https://uatcdn.pyrworkshop.com/images/" :
  "https://cdn.pyrworkshop.com/images/";
if (currentImage.value.isMainImage) {
  host = host.concat(currentProduct.value.sku != null && currentProduct.value.sku.includes("-A-") ? "acc/" : "");
} else {  // additional images
  host = host.concat("zoomed/");
}
let _products = trgtProducts.value;
let _newProduct = _products.find(e => e.SK == "new");
let _images = _newProduct.alt_images;

if (_newProduct && currentImage.value != null && imageCropper.base64Url != "") {

  //console.log("image before", currentImage.value);
  
  const index = _products.indexOf(_newProduct);

  const url = new URL(currentImage.value.Image);
  const pathname = url.pathname;
  var name = pathname.substring(pathname.lastIndexOf('/') + 1);
  name = addSuffixToFilenameRegex(name, moment().format("yyyyMMDDHHmmss"));
  if (!name.endsWith(".jpg") && !name.endsWith(".jpeg")) {
    name = name.concat(".jpg");
  }
  console.log("file name: ", name);

  //fileButton1.value[0]
  const file = {
    base64Data: imageCropper.base64Url.split(',')[1],
    name: name,
    sizeBytes: getBase64ImageSize(imageCropper.base64Url),
    type: "image/jpeg"
  };
  //console.log("file", file);
  console.log("subfolder: ", (currentImage.value.isMainImage ? (currentProduct.value.sku != null && currentProduct.value.sku.includes("-A-") ? "/acc" : "") : "/zoomed"));
  query_file_upload.trigger({ // query_image_upload
    additionalScope: {
      //file: file,
      subfolder: (currentImage.value.isMainImage ? (currentProduct.value.sku != null && currentProduct.value.sku.includes("-A-") ? "/acc" : "") : "/zoomed"),
      //brand: 0
      filename: name,
      base64Data: imageCropper.base64Url.split(',')[1]
    },
    onSuccess: function (data) {
      //console.log("data", data);
      if (currentImage.value.isMainImage == true) {
        let _main_image = _newProduct.main_image;
        _main_image.Image = host + name;
        _main_image.Width = 1600;
        _main_image.Height = 1200;
        _main_image.Size = getBase64ImageSize(imageCropper.base64Url);
        _newProduct.main_image = _main_image;
        
      } else if (_images && currentImage.value.index >= 0) {
        let _alt_image = _images[currentImage.value.index];
        _alt_image.Image = host + name;
        _alt_image.Width = 1600;
        _alt_image.Height = 1200;
        _alt_image.Size = getBase64ImageSize(imageCropper.base64Url);
        _images[currentImage.value.index] = _alt_image;
        _newProduct.alt_images = _images;
      
      }
      // console.log(_newProduct);
      
      _products[index] = _newProduct;
      imageTitleIndex.setValue(null);
      currentImage.setValue(null);
      //console.log("_products");
      newProduct.setValue(_newProduct);
      trgtProducts.setValue(_products);
      modalImageEdit.hide();
    
      products_to_columns.trigger();
      //console.log("finish");

    }
  });  

}