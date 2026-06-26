if (query_ai_prompt_combine.data != null && query_ai_prompt_combine.data.Item != null && textAIPromptCombine.value.trim() == "") {
  query_ai_prompt_delete.trigger({
    additionalScope: {
      promptType: "combine"
    },
    onSuccess: function (data) {
      //console.log("query_ai_prompt_delete", data);
      query_ai_prompt_combine.trigger();
      return { data: true };
    },
    onFailure: function (error) {
      utils.showNotification({title: "AI Prompt", description: "AI Prompts failed to save. \nPlease try again or contact support team.", notificationType: "error"});
      console.log(error);
      return false;
    }
  });  
} else if (textAIPromptCombine.value.trim() != "") {
  query_ai_prompt_update.trigger({
    additionalScope: {
      promptType: "combine",
      promptText: textAIPromptCombine.value.trim()
    },
    onSuccess: function (data) {
      //utils.showNotification({title: "AI Prompt", description: "AI Prompts have been saved. You can now submit the product to Reprocess.", notificationType: "success"});
      //query_ai_prompt_site.trigger();
      query_ai_prompt_combine.trigger();
      //modalAIPrompt.hide();
    },
    onFailure: function (error) {
      utils.showNotification({title: "AI Prompt", description: "Retrieve Attributes AI Prompt failed to save. \nPlease try again or contact support team.", notificationType: "error"});
      console.log(error);
    }
  });
}