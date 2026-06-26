<ModalFrame
  id="modalAddSite"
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
>
  <Header>
    <Text
      id="modalTitle2"
      value="### External Product URL"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton2"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="c163cccc"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalAddSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextInput
      id="urlValue"
      iconBefore="bold/interface-link"
      label="URL"
      labelWidth="10"
      patternType="url"
      placeholder="pyramydair.com"
      value="{{newSite.value}}"
    >
      <Event
        id="0bf7742f"
        event="submit"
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
        pluginId="site_add"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
  </Body>
  <Footer>
    <Button id="buttonAdd" text="Add">
      <Event
        id="2a7a53a7"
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
        pluginId="site_add"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button3"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="56691746"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAddSite"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
