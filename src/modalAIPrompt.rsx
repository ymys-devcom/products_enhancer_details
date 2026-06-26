<ModalFrame
  id="modalAIPrompt"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="medium"
>
  <Header>
    <Text
      id="modalTitle7"
      value="### AI Prompts (Product Level)"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton7"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="cd21b418"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalAIPrompt"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text13"
      value="Customize AI prompts (instructions) at the product level before triggering reprocessing.
If custom prompt(s) are not set for the current product, default AI Prompt(s) from the Settings will be used."
      verticalAlign="center"
    />
    <Include src="./tabbedContainer1.rsx" />
  </Body>
  <Footer>
    <Button id="buttonAdd3" text="Save">
      <Event
        id="c2bdf6c0"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="update_ai_prompts"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button11"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="7c433ab9"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAIPrompt"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="b1e52cf7"
    event="show"
    method="resetValue"
    params={{ ordered: [] }}
    pluginId="textAIPromptSite"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
  <Event
    id="94ed6cb9"
    event="show"
    method="resetValue"
    params={{ ordered: [] }}
    pluginId="textAIPromptCombine"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>
