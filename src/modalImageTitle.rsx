<ModalFrame
  id="modalImageTitle"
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
      id="modalTitle5"
      value="### Image Description"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton5"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="bdbf1f75"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalImageTitle"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextInput
      id="txtNewTitle"
      inputTooltip="`Enter` to save, `Esc` to cancel"
      label=""
      labelPosition="top"
      placeholder="Enter Description"
      value="{{ imageTitleIndex.value != null && imageTitleIndex.value >= 0 ? newProduct.value.alt_images[imageTitleIndex.value].Description : null }}"
    >
      <Event
        id="296d8469"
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
        pluginId="updateImageDescription"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
  </Body>
  <Footer>
    <Button id="button7" text="Save">
      <Event
        id="9e13a4b0"
        enabled="false"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nlet _images = _newProduct.alt_images;\n\nif (_newProduct && _images && imageTitleIndex.value >= 0) {\n  const index = _products.indexOf(_newProduct);\n  _images[imageTitleIndex.value].Description = txtNewTitle.value;\n  _newProduct.alt_images = _images;\n  \n  _products[index] = _newProduct;\n  imageTitleIndex.setValue(null);\n  //console.log("_products");\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  modalImageTitle.hide();\n\n  products_to_columns.trigger();\n  //console.log("finish");\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="7d16851c"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="updateImageDescription"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button8"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="cdb44909"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalImageTitle"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
