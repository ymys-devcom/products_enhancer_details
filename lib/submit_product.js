if (trgtProducts.value == undefined || trgtProducts.value == null || trgtProducts.value[0] == null ) {
  return;
}

let product = trgtProducts.value.find(e => e.SK == "new");//[0];
product.status = "approved";
const keys = Object.keys(product);

var expr = "";
var names = {};
var values = {};

keys.forEach(key => {
  if (!["PK", "SK", "entity"].includes(key)) {
    expr = expr + (expr.length > 0 ? ", " : "") + `#${key} = :${key}`;
  
    // names = names + (names.length > 0 ? ", " : "") + `"#${key}" = "${key}"`;
    names[`#${key}`] = `${key}`;
  
    // values = values + (values.length > 0 ? ", " : "") + `"#${key}" = "${key}"`;
    values[`:${key}`] = product[key];
  }
})

//names = `{${names}}`;

update_expression.setValue(expr);
update_attribute_names.setValue(names);
update_attribute_values.setValue(values);

console.log(expr);
console.log(names);
console.log(values); // JSON.stringify(values)

await query_product_update.trigger({ 
    onSuccess: function(data) {
      //console.log("data: ", data);
      query_status_update.trigger({
        additionalScope:{ status: "approved" },
        onSuccess: function (data) {
          console.log("data", data);
          if (data.success == true) {
            utils.showNotification({title: "Submitted", description: "Product enhancements have been submitted", notificationType: "success"});
            utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", { queryParams: { _embed: true }});
          }
        },
        onFailure: function (error) {
          utils.showNotification({title: "Status not changed", description: "Product status have not been changed.", notificationType: "error", duration: 10});
      
          if (query_status_update.error != null) {
            console.log("err: ", error);
            //console.log("message: ", JSON.parse(error));
          }
        }
      });
    },
    onFailure: function (error) {
      utils.showNotification({title: "Submit Failed", description: "Product enhancements have not been submitted.", notificationType: "error", duration: 10});

      if (query_product_update.error != null) {
        console.log("err: ", error);
        //console.log("message: ", JSON.parse(error));
      }
    }
  });

//  products.setValue(pivoted);

/*
#name = :name, #status = :status, #entity = :entity, #description = :description, #price = :price, #images = :images

{ "#name": "name", "#status": "status", "#entity": "entity",
"#description": "description",
"#price": "price", "#images": "images" }

{
    ":name": "Vertical Pocket",
    ":status": "processed",
    ":price": "10",
	":entity": "product",
	":description": "Mace Brand Chameleon Pepper Spray Desc",
	":images": [
		"https://uat.pyrworkshop.com/images/acc/fe7f393a3bbe4f29a88ff79320210496.png",
		"https://uat.pyrworkshop.com/images/acc/fe7f393a3bbe4f29a88ff79320210496.png"
	]
}
*/