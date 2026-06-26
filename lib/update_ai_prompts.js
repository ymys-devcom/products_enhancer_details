update_prompt_site.trigger({
  onSuccess: function (data) {
    //console.log("prompt update trigger", data);
    update_prompt_combine.trigger({
      onSuccess: function (data) {
        utils.showNotification({title: "AI Prompt", description: "AI Prompts have been saved. You can now submit the product to Reprocess.", notificationType: "success"});
        //query_ai_prompt_site.trigger();
        //query_ai_prompt_combine.trigger();
        modalAIPrompt.hide();
      }/*,
      onFailure: function (error) {
        utils.showNotification({title: "AI Prompt", description: "AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
        console.log(error);
      }*/
    });
    
  },
  onFailure: function (error) {
    utils.showNotification({title: "AI Prompt", description: "AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
    console.log(error);
  }
});