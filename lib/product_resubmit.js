if (currentProduct.value != null && currentProduct.value.is_mp_product == true && currentProduct.value.mp_product_id == null) {
  utils.showNotification({title: "Re-submit failed", description: "Product re-submission can't be started. Please remove currentproduct from the Queue and start enhaning from scratch.", notificationType: "warning", duration: 10});

  return;
}

query_status_update.trigger({
  additionalScope:{ status: "reprocessing" },
  onSuccess: function (data) {
    console.log("data", data);
    if (data.success == true) {
      query_enrichment_add.trigger({
        onSuccess: function (data) {
          // console.log("data", data);
          utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", {queryParams: {_embed: true}});
        },
        onFailure: function (error) {
          utils.showNotification({title: "Re-submit failed", description: "Product re-submission has failed.", notificationType: "error", duration: 10});
      
          if (query_enrichment_add.error != null) {
            console.log("err: ", error);
            //console.log("message: ", JSON.parse(error));
          }
        }
      });

      utils.showNotification({title: "Submitted", description: "Request for Reprocess have been submitted", notificationType: "success"});
      //utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", { queryParams: { _embed: true }});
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


//  await query_product_remove.trigger({
//    additionalScope:{ productid: product_id.value },
//    onSuccess: function (data) {
//      // console.log("data", data);
//      if (data.success == true) {
//        /*const prod = currentProduct.value;
//        prod.status = "new";
//        prod.error = null;
//        query_product_add.trigger({
//          additionalScope:{ product: prod },
//          onSuccess: function (data) {
//            // console.log("data", data);
//            if (data.success == true) {*/
//              query_enrichment_add.trigger({
//                onSuccess: function (data) {
//                  // console.log("data", data);
//                  utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", {queryParams: {_embed: true}});
//                },
//                onFailure: function (error) {
//                  utils.showNotification({title: "Re-submit failed", description: "Product re-submission has failed.", notificationType: "error", duration: 10});
            
//                  if (query_enrichment_add.error != null) {
//                    console.log("err: ", error);
//                    //console.log("message: ", JSON.parse(error));
//                  }
//                }
//              });
//            /*}
//          },
//          onFailure: function (error) {
//            utils.showNotification({title: "Re-submit failed", description: "Product re-submission has failed.", notificationType: "error", duration: 10});
      
//            if (query_status_update.error != null) {
//              console.log("err: ", error);
//              //console.log("message: ", JSON.parse(error));
//            }
//          }
//        });   */ 
//      }
//    },
//    onFailure: function (error) {
//      utils.showNotification({title: "Re-submit failed", description: "Product re-submission has failed.", notificationType: "error", duration: 10});

//      if (query_status_update.error != null) {
//        console.log("err: ", error);
//        //console.log("message: ", JSON.parse(error));
//      }
//    }
//  });