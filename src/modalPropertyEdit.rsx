<ModalFrame
  id="modalPropertyEdit"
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
      id="modalTitle1"
      value="### {{/*editProperty.value*/ attributes.value == null || attributes.value.find(e => e.code == editProperty.value) == null ? editProperty.value : attributes.value.find(e => e.code == editProperty.value).name}}"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="959eff47"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalPropertyEdit"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="txtNewValue"
      autoResize={true}
      customValidation={
        '{{ txtNewValue.value == "" ? "" : \n  isNaN(txtNewValue.value) && validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "maxLength") >= 0 && txtNewValue.value.length > validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxLength").value ? validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxLength").message : (\n    isNaN(txtNewValue.value) && validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "minLength") >= 0 && txtNewValue.value.length < validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "minLength").value ? validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "minLength").message : (\n      !isNaN(txtNewValue.value) && validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "maxValue") >= 0 && parseFloat(txtNewValue.value) > validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxValue").value ? validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxValue").message : (\n        !isNaN(txtNewValue.value) && validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "minValue") >= 0 && parseFloat(txtNewValue.value) < validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "minValue").value ? validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "minValue").message : ( \n          !isNaN(txtNewValue.value) && validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "decimalPlaces") >= 0 && txtNewValue.value.split(".")[1]?.length > validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "decimalPlaces").value ? validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "decimalPlaces").message : ( ""\n          )\n        )\n      )\n    )\n  ) }}'
      }
      label=""
      labelPosition="top"
      margin="0"
      maxLength={
        '{{ validationRules.value == null || validationRules.value.length == 0 || validationRules.value.findIndex(e => e.attribute == editProperty.value && e.rulecode == "maxLength") < 0 ? null : validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxLength").value }}'
      }
      maxLines="20"
      minLength=""
      minLines="1"
      placeholder="Enter value"
      showCharacterCount={
        '{{ validationRules.value != null /*&& validationRules.value.find(e => e.attribute == editProperty.value) != null*/ && validationRules.value.some(e => e.attribute == editProperty.value && e.rulecode == "maxLength") && validationRules.value.find(e => e.attribute == editProperty.value && e.rulecode == "maxLength").value != null }}'
      }
      value="{{newProduct.value[editProperty.value]}}"
    />
  </Body>
  <Footer>
    <Button id="button2" text="Save">
      <Event
        id="a7787a9f"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\n\nif (_newProduct) {\n  const index = _products.indexOf(_newProduct);\n  _newProduct[editProperty.value] = txtNewValue.value;\n  _products[index] = _newProduct;\n  //console.log("_products");\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  modalPropertyEdit.hide();  \n\n  products_to_columns.trigger();\n  ///console.log("finish");\n}',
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
      id="button1"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="3567aedf"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalPropertyEdit"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="de756570"
    event="show"
    method="validate"
    params={{ ordered: [] }}
    pluginId="txtNewValue"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>
