query_global_prompt_update.trigger({
  additionalScope: {
    promptType: "site",
    promptText: textAIPromptSite.value.trim()
  },
  onSuccess: function (data) {
    utils.showNotification({title: "AI Prompt", description: "Global AI Prompts have been saved. You can now submit the product to Reprocess.", notificationType: "success"});
    query_global_prompt_site.trigger();
  },
  onFailure: function (error) {
    utils.showNotification({title: "AI Prompt", description: "Global AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
    console.log(error);
  }
});
