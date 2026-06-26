<ModalFrame
  id="modalSuppress"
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
      id="modalTitle6"
      value="### Suppress Website"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton6"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="b27e0b2e"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalSuppress"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <RadioGroup
      id="radioGroupSites"
      data={
        '{{trgtProducts.value.filter(e => !["new", "pyramyd", "openai"].includes(e.SK) )}}'
      }
      groupLayout="singleColumn"
      label="Select a Website to Suppress from being considered as a source of information"
      labelPosition="top"
      value=""
      values="{{ new URL(item.SK).host}}"
    />
  </Body>
  <Footer>
    <Button
      id="buttonAdd2"
      disabled={'{{radioGroupSites.value == ""}}'}
      text="Suppress"
    >
      <Event
        id="7b293e6a"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'query_suppress.trigger({\n  additionalScope:{suppressSite: radioGroupSites.value},\n  onSuccess: function(data) {\n    utils.showNotification({title: "Site Suppressed", notificationType: "success"});\n    modalSuppress.hide();\n  }\n});',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button10"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="1116ebf8"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalSuppress"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
