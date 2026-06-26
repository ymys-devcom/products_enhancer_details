if (urlValue.value != "") {
  await newSite.setValue(urlValue.value);
  buttonAdd.setDisabled(true);
  urlValue.setDisabled(true);

  await query_add_site.trigger({ 
    onSuccess: function(data) {
      buttonAdd.setDisabled(false);
      urlValue.setDisabled(false);
      //console.log("data: ", data);
      utils.showNotification({title: "Site added", description: "New Site has been added. Please wait a few minutes to process data and refresh the page.", notificationType: "success"});
      //utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", { queryParams: { _embed: "true" }});
      let _newProduct = srcProducts.value.find(e => e.SK == "new");
      let newSiteProduct = Object.assign({}, _newProduct);
      newSiteProduct.SK = urlValue.value;
      
      var processingArray = trgtProducts.value;
      processingArray.push(newSiteProduct);
      trgtProducts.setValue(processingArray);
      products_to_columns.trigger();
      
      newSite.setValue(null);
      modalAddSite.hide();
    },
    onFailure: function (error) {
      buttonAdd.setDisabled(false);
      urlValue.setDisabled(false);

      utils.showNotification({title: "Failed", description: "New Site has not been added.", notificationType: "error", duration: 10});

      if (query_product_update.error != null) {
        console.log("err: ", error);
        //console.log("message: ", JSON.parse(error));
      }
    }
  });
  console.log("finish");
 
}