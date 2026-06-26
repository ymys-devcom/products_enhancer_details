await query_status_update.trigger({
  additionalScope:{ status: "cancelation started" },
  onSuccess: function (data) {
    console.log("data", data);
    if (data.success == true) {
      utils.openApp("cc50973a-58a9-11ef-9cb0-87e03f65eba2", {queryParams: {_embed: true}});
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