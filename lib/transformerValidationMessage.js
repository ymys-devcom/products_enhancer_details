// Reference external variables with curly brackets or using JS variables
var message = '';
const product = {{ newProduct.value }};
const currProduct = {{ currentProduct.value }};

if (product == null || product == undefined) {
  return '';
}

function checkAttr(attr) {
  //product = newProduct.value;
  const attrs = {{ attributes.value }};
  if (attrs != null && attrs.length > 0 || product == null || product == undefined) {
    const attribute = attrs.find(e => e.code == attr);
    if (attribute != null && attribute.validationrules != null && product[attr] != null) {
      var message = "";
      let rules = JSON.parse(attribute.validationrules);
      for (var i in rules) { //rules.forEach(rule => 
        //console.log(rules[i]);
        switch (rules[i].code) {
          case "minLength": 
            if (product[attr].length < rules[i].value) {
              //message += attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
              message += rules[i].message + '\n';
            }
            break;
          case "maxLength": 
            if (product[attr].length > rules[i].value) {
              //message += attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
              message += rules[i].message + '\n';
            }
            break;
          case "minValue": 
            if (parseFloat(product[attr]) < rules[i].value) {
              //message += attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
              message += rules[i].message + '\n';
            }
            break;
          case "maxValue": 
            if (parseFloat(product[attr].length) > rules[i].value) {
              //message += attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
              message += rules[i].message + '\n';
            }
            break;
          case "decimalPlaces": 
            if (String(product[attr]).split(".")[1]?.length > rules[i].value) {
              //message += attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
              message += rules[i].message + '\n';
            }
            break;
          case "required": 
            if (product[attr] == null || product[attr].length == 0) {
              //message += attribute.name + ' is required\n';
              message += rules[i].message + '\n';
            }
            break;
        }
      }//);
      //console.log(rules);
      return message;
      //return attribute.name + ' must be no more than ' + attribute.maxlength + '\n';
    } else {
      return '';
    }
  } else {
    return '';
  }
}

// check all properties
Object.keys(product).forEach(key => 
  message += checkAttr(key)  
);

const minW = (currProduct.is_mp_product == undefined || currProduct.is_mp_product == null ? false : currProduct.is_mp_product) ? 900 : 400;
const minH = (currProduct.is_mp_product == undefined || currProduct.is_mp_product == null ? false : currProduct.is_mp_product) ? 500 : 300;
//console.log(minW, minH);

// check main image size
if (product.main_image != null && (product.main_image.Width < minW || 
    product.main_image.Height < minH || 
    (product.main_image.Size != null && product.main_image.mage > 10000000))) {
  message += 'Main Image must be **JPG/JPEG/PNG** at least **' + minW + ' px** wide and **' + minH + ' px** tall and less than **10,000 KB**.';
} 

var altValidated = true;
product.alt_images.forEach(img => 
  altValidated = altValidated && (img.Width >= minW && 
    (img.Height >= minH) && 
    (img.Size == null || img.Size < 10000000))
);

if (!altValidated) {
  message += 'Additional Images must be **JPG/JPEG/PNG** at least **' + minW + ' px** wide and **' + minH + ' px** tall and less than **10,000 KB**.';
}

return message;