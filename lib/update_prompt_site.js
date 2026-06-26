if (query_ai_prompt_site.data != null && query_ai_prompt_site.data.Item != null && textAIPromptSite.value.trim() == "") {
  query_ai_prompt_delete.trigger({
    additionalScope: {
      promptType: "site"
    },
    onSuccess: function (data) {
      //console.log("query_ai_prompt_delete", data);
      query_ai_prompt_site.trigger();
      return { data: true };
    },
    onFailure: function (error) {
      utils.showNotification({title: "AI Prompt", description: "AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
      console.log(error);
      return false;
    }
  });  
} else if (textAIPromptSite.value.trim() != "") {
  query_ai_prompt_update.trigger({
    additionalScope: {
      promptType: "site",
      promptText: textAIPromptSite.value.trim()
    },
    onSuccess: function (data) {
      //console.log("query_ai_prompt_update", data);
      query_ai_prompt_site.trigger();
      return { data: true };
    },
    onFailure: function (error) {
      utils.showNotification({title: "AI Prompt", description: "AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
      console.log(error);
      return false;
    }
  });
}