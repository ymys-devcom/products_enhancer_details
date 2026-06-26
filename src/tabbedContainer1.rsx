<Container
  id="tabbedContainer1"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  margin="0"
  overflowType="hidden"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Tabs
      id="tabs1"
      itemMode="static"
      navigateContainer={true}
      targetContainerId="tabbedContainer1"
      value="{{ self.values[0] }}"
    >
      <Option id="15cfc" value="Tab 1" />
      <Option id="da6b0" value="Tab 2" />
      <Option id="6ba46" value="Tab 3" />
    </Tabs>
  </Header>
  <View
    id="f2324"
    icon={
      '{{ textAIPromptSite.value.trim().length == 0 ? "/icon:bold/interface-geometric-circle-alternate" : "/icon:bold/interface-geometric-circle" }}'
    }
    iconPosition="left"
    viewKey="Retrieve Attributes"
  >
    <TextArea
      id="textAIPromptSite"
      autoResize={true}
      label="Retrieve the attributes based on the raw product details content"
      labelPosition="top"
      margin="0"
      minLines={2}
      placeholder="Enter prompt or copy from Global settings and customize as needed"
      value={
        '{{ query_ai_prompt_site.data == null || query_ai_prompt_site.data.Item == undefined ? "" :  query_ai_prompt_site.data.Item.text }}'
      }
    />
    <Button
      id="button14"
      disabled={'{{ textAIPromptSite.value.trim() == "" }}'}
      heightType="auto"
      horizontalAlign="left"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Clear"
    >
      <Event
        id="fdb7f446"
        event="click"
        method="clearValue"
        params={{
          ordered: [
            { value: "{{ query_global_prompt_site.data.Items[0].text }}" },
          ],
        }}
        pluginId="textAIPromptSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button13"
      disabled={
        '{{ query_global_prompt_site.data == null || query_global_prompt_site.data.Items == undefined || query_global_prompt_site.data.Items[0] == null || query_global_prompt_site.data.Items[0].text.trim() == "" }}'
      }
      heightType="auto"
      horizontalAlign="left"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Reset from Defaults"
      tooltipText="Reset AI Prompt from Global Settings"
    >
      <Event
        id="1ac6dcd3"
        event="click"
        method="setValue"
        params={{
          ordered: [
            { value: "{{ query_global_prompt_site.data.Items[0].text }}" },
          ],
        }}
        pluginId="textAIPromptSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button16"
      disabled={'{{ textAIPromptSite.value.trim() == "" }}'}
      heightType="auto"
      horizontalAlign="right"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Apply Globally "
      tooltipText="Reset AI Prompt from Global Settings"
    >
      <Event
        id="69ec4a46"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="update_global_prompt_site"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="30171983"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="update_prompt_site"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </View>
  <View
    id="25add"
    icon={
      '{{ textAIPromptCombine.value.trim().length == 0 ? "/icon:bold/interface-geometric-circle-alternate" : "/icon:bold/interface-geometric-circle" }}'
    }
    iconPosition="left"
    viewKey="Generate Summary"
  >
    <TextArea
      id="textAIPromptCombine"
      autoResize={true}
      label="Generate a summarized product based on the previously prepared products"
      labelPosition="top"
      margin="0"
      minLines={2}
      placeholder="Enter prompt or copy from Global settings and customize as needed"
      value={
        '{{ query_ai_prompt_combine.data == null || query_ai_prompt_combine.data.Item == undefined ? "" : query_ai_prompt_combine.data.Item.text }}'
      }
    />
    <Button
      id="button15"
      disabled={'{{ textAIPromptCombine.value.trim() == "" }}'}
      heightType="auto"
      horizontalAlign="left"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Clear"
    >
      <Event
        id="b5bb085f"
        event="click"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="textAIPromptCombine"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button12"
      disabled={
        '{{ query_global_prompt_combine.data == null || query_global_prompt_combine.data.Items == undefined || query_global_prompt_combine.data.Items[0] == null || query_global_prompt_combine.data.Items[0].text.trim() == "" }}'
      }
      heightType="auto"
      horizontalAlign="left"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Reset from Defaults"
      tooltipText="Reset AI Prompt from Global Settings"
    >
      <Event
        id="a0dc2f33"
        event="click"
        method="setValue"
        params={{
          ordered: [
            { value: "{{ query_global_prompt_combine.data.Items[0].text }}" },
          ],
        }}
        pluginId="textAIPromptCombine"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button17"
      disabled={'{{ textAIPromptCombine.value.trim() == "" }}'}
      heightType="auto"
      horizontalAlign="right"
      margin="0"
      style={{
        ordered: [
          { border: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { hoverBackground: "rgba(232, 218, 218, 0)" },
        ],
      }}
      styleVariant="outline"
      text="Apply Globally "
      tooltipText="Reset AI Prompt from Global Settings"
    >
      <Event
        id="30afd79f"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="update_global_prompt_combine"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="30a2a0e4"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="update_prompt_combine"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </View>
</Container>
