// Reference external variables with curly brackets or using JS variables
var message = "";
const currProduct = {{ currentProduct.value }};
const otherProducts = {{ trgtProducts.value }};

message += currProduct.error != undefined ? "**" + currProduct.error.message + "**" : "";

// check all sites
otherProducts.forEach(p => 
  message += (p.status == "completed" && p.result == "failed" && p.message != null) ? "\n\n**" + p.SK + ":**\n"+ p.message : ""
);

return message;