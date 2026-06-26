<App>
  <Include src="./functions.rsx" />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <CustomAppTheme
    id="$appTheme"
    _migrated={true}
    automatic={[
      "#fde68a",
      "#eecff3",
      "#a7f3d0",
      "#bfdbfe",
      "#c7d2fe",
      "#fecaca",
      "#fcd6bb",
    ]}
    borderRadius="4px"
    canvas="#fbf9f9"
    danger="#dc2626"
    defaultFont={{ size: "12px", name: "montserrat" }}
    h1Font={{ size: "36px" }}
    h2Font={{ size: "28px" }}
    h3Font={{ size: "24px" }}
    h4Font={{ size: "18px" }}
    h5Font={{ size: "16px" }}
    h6Font={{ size: "14px" }}
    highlight="#fde68a"
    info="#3170f9"
    primary="#cc0000"
    secondary=""
    success="#059669"
    surfacePrimary="#ffffff"
    surfacePrimaryBorder=""
    surfaceSecondary="#ffffff"
    surfaceSecondaryBorder=""
    tertiary=""
    textDark="#272937"
    textLight="#ffffff"
    warning="#cd6f00"
  />
  <UrlFragments id="$urlFragments" value={{ ordered: [{ "": "" }] }} />
  <Include src="./src/modalAddSite.rsx" />
  <Include src="./src/modalAIPrompt.rsx" />
  <Include src="./src/modalImageEdit.rsx" />
  <Include src="./src/modalImages.rsx" />
  <Include src="./src/modalImageSelector.rsx" />
  <Include src="./src/modalImageTitle.rsx" />
  <Include src="./src/modalPropertyEdit.rsx" />
  <Include src="./src/modalSuppress.rsx" />
  <Frame
    id="$main"
    _disclosedFields={{ array: [] }}
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    style={{ ordered: [{ canvas: "rgb(251, 249, 249)" }] }}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      marginType="normal"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="c9776"
        appTarget="cc50973a-58a9-11ef-9cb0-87e03f65eba2"
        itemType="app"
        label="Product Enhancer Queue"
      >
        <Event
          id="c10fa3aa"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Option>
      <Option
        id="b1007"
        appTarget="95d4727c-b0a5-11ef-ac92-47b7eb634059"
        itemType="custom"
        label="Product Enhancer"
      />
    </Breadcrumbs>
    <Spacer id="spacer1" marginType="normal" />
    <Text
      id="text1"
      marginType="normal"
      value="## {{currentProduct.value.name}}"
      verticalAlign="center"
    />
    <Link
      id="link3"
      hidden="{{currentProduct.value == null || currentProduct.value.mp_product_url == null}}"
      horizontalAlign="right"
      iconAfter="bold/interface-link-square-alternate"
      showUnderline="hover"
      text="Mirakl"
      textSize="default"
      tooltipText="{{currentProduct.value.mp_product_url}}"
    >
      <Event
        id="4d00b490"
        event="click"
        method="openUrl"
        params={{
          ordered: [{ url: "{{currentProduct.value.mp_product_url}}" }],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Link
      id="link2"
      hidden="{{ currentProduct.value == null ||  currentProduct.value.link_url == null}}"
      horizontalAlign="right"
      iconAfter="bold/interface-link-square-alternate"
      showUnderline="hover"
      text="Pyramyd"
      textSize="default"
      tooltipText="{{currentProduct.value.link_url}}"
    >
      <Event
        id="47b31243"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: '{{ currentProduct.value.link_url /*urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/" + currentProduct.value.sku : "https://pyramydair.com/" + currentProduct.value.sku */}}',
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Spacer id="spacer9" marginType="normal" />
    <TagsWidget2
      id="tags1"
      allowWrap={true}
      colorByIndex="{{ i == 0 ? transformerStatusColor.value : theme.canvas }}"
      data={
        '[{{ currentProduct.value.status == "processing" ? "Processing..." : (currentProduct.value.status == "cancelation started" ? "Canceling..." : (currentProduct.value.status == "gettingmore" ? "Getting More..." : ( _.startCase(currentProduct.value.status))))}}, {{ "on " + moment(currentProduct.value.status_last_change_date).format("M/D/YYYY h:mm A") }}]'
      }
      style={{ ordered: [{ defaultBackground: "automatic" }] }}
    />
    <ButtonGroup2
      id="buttonGroup1"
      alignment="right"
      overflowPosition={4}
      overlayMinWidth="200"
    >
      <ButtonGroup2-Button
        id="b7914"
        disabled={
          '{{ ["approved", "completed", "canceled", "cancelation started"].includes(currentProduct.value.status)}}'
        }
        icon="bold/interface-add-1"
        iconPosition="left"
        styleVariant="outline"
        text="Add External Product URL"
      >
        <Event
          id="d3cb0506"
          event="click"
          method="show"
          params={{ ordered: [] }}
          pluginId="modalAddSite"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="0333f"
        disabled={
          '{{ ["approved", "completed", "canceled", "cancelation started"].includes(currentProduct.value.status)}}'
        }
        icon="bold/interface-delete-1"
        iconPosition="left"
        styleVariant="outline"
        text="Remove from Queue"
      >
        <Event
          id="7cc84347"
          event="click"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="product_reject"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="42eb8"
        icon="bold/interface-arrows-loop"
        iconPosition="left"
        styleVariant="outline"
        text="Get More Results..."
      >
        <Event
          id="6096358e"
          event="click"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="get_more_results"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="916b7"
        disabled={
          '{{ ["approved", "completed", "canceled", "cancelation started"].includes(currentProduct.value.status) || trgtProducts.value.length < 3 /*|| (transformerValidationMessage.value != null && transformerValidationMessage.value  != \'\')*/ }}'
        }
        icon="bold/interface-validation-check"
        iconPosition="left"
        styleVariant="solid"
        text="Submit"
      >
        <Event
          id="8bc6473c"
          enabled="false"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "6abdc46c-1cdf-11ef-acc3-d7a0eda619af" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "draftId" }, { value: "-1" }] },
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="6bbbe39c"
          event="click"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="submit_product"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="2ddb4"
        icon="bold/interface-arrows-loop"
        iconPosition="left"
        styleVariant="outline"
        text="Re-Process"
      >
        <Event
          id="e48eef30"
          event="click"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="product_resubmit"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="f4250"
        icon="bold/mail-chat-bubble-text-square-alternate"
        iconPosition="left"
        styleVariant="outline"
        text="AI Prompts"
      >
        <Event
          id="d4eb18eb"
          event="click"
          method="show"
          params={{ ordered: [] }}
          pluginId="modalAIPrompt"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="214f6"
        disabled={
          '{{trgtProducts.value.filter(e => !["new", "pyramyd", "openai"].includes(e.SK) ).length == 0}}'
        }
        icon="bold/interface-minus-1"
        iconPosition="left"
        styleVariant="outline"
        text="Suppress Website"
      >
        <Event
          id="e6b18c65"
          event="click"
          method="show"
          params={{ ordered: [] }}
          pluginId="modalSuppress"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
    <Spacer id="spacer4" marginType="normal" />
    <Container
      id="container1"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden={
        '{{ !(currentProduct.value && currentProduct.value.error) && transformerProcessingStatusMessage.value == ""}}'
      }
      padding="0"
      showBody={true}
      style={{ ordered: [{ background: "highlight" }] }}
    >
      <Header>
        <Text
          id="containerTitle1"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="8d385" viewKey="View 1">
        <Text
          id="text3"
          hidden=""
          value="{{ transformerProcessingStatusMessage.value /*currentProduct.value.error != undefined ? currentProduct.value.error.message : null*/ }}"
          verticalAlign="center"
        />
      </View>
    </Container>
    <Container
      id="container6"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="{{ transformerValidationMessage.value  == null || transformerValidationMessage.value  == '' }}"
      padding="0"
      showBody={true}
      style={{ ordered: [{ background: "danger" }] }}
    >
      <Header>
        <Text
          id="containerTitle6"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="8d385" viewKey="View 1">
        <Text
          id="text11"
          hidden=""
          value="{{ transformerValidationMessage.value }}"
          verticalAlign="center"
        />
      </View>
    </Container>
    <Spacer
      id="spacer5"
      hidden="{{ !currentProduct.value || !currentProduct.value.error }}"
      marginType="normal"
    />
    <Table
      id="table_products"
      alwaysShowRowSelectionCheckboxes={true}
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ products.value }}"
      defaultFilters={{
        0: {
          ordered: [
            { id: "dffc7" },
            { columnId: "2b994" },
            { operator: "isNoneOf" },
            { value: '["PK", "entity", "productId"]' },
            { disabled: false },
          ],
        },
      }}
      defaultSelectedRow={{ mode: "none", indexType: "display", index: 0 }}
      defaultSort={[
        { object: { columnId: "93772", direction: "desc" } },
        { object: { columnId: "2b994", direction: "asc" } },
      ]}
      emptyMessage="Product not found."
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      hidden=""
      linkedFilterId=""
      persistRowSelection={true}
      primaryKeyColumnId="2b994"
      rowBackgroundColor={
        '{{ currentRow.State == "C" ? "#f5f5f5" : (currentRow.State == "I" ? "#FFF5F5" : (currentRow.State == "R" ? "#FAFFFA" : ""))}}'
      }
      rowHeight="medium"
      rowSelection="none"
      showBorder={true}
      showHeader={true}
      style={{ borderRadius: "10px" }}
      templatePageSize="20"
    >
      <Column
        id="2b994"
        alignment="left"
        editable="false"
        format="string"
        groupAggregationMode="none"
        key="property_name"
        label="Property name"
        placeholder="Enter value"
        position="left"
        size={203.296875}
        summaryAggregationMode="none"
        valueOverride={
          '{{ item == "SK" ? "(URL)" : (item == "sku" ? "SKU" : item) }}'
        }
      />
      <Column
        id="313a9"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[0].SK == "new" ? "#D6F1FC30" : "" }}'
        }
        cellTooltip="{{ item }}"
        cellTooltipMode="overflow"
        editable="false"
        format="multilineString"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="Site_1"
        label={
          '{{ trgtProducts.value[0].SK == "new" ? "New Value" : trgtProducts.value[0].SK }}'
        }
        placeholder="Enter value"
        position="left"
        referenceId="trgtProductsValue0SkNewNewValueTrgtProductsValue0Sk"
        size={243}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                {
                  showWhen:
                    '{{ /*attributes.value == null || attributes.value.find(e => e.code == currentRow.property ) == null || attributes.value.find(e => e.code == currentRow.property).maxlength == null ? false : item.length > attributes.value.find(e => e.code == currentRow.property).maxlength */\n validationRules.value != null && (\n  (isNaN(item) && validationRules.value.findIndex(e => e.attribute == currentRow.property && e.rulecode == "maxLength") >= 0 && item.length > validationRules.value.find(e => e.attribute == currentRow.property && e.rulecode == "maxLength").value) || \n  (isNaN(item) && validationRules.value.findIndex(e => e.attribute == currentRow.property && e.rulecode == "minLength") >= 0 && item.length < validationRules.value.find(e => e.attribute == currentRow.property && e.rulecode == "minLength").value) || \n   (!isNaN(item) && validationRules.value.findIndex(e => e.attribute == currentRow.property && e.rulecode == "maxValue") >= 0 && parseFloat(item) > validationRules.value.find(e => e.attribute == currentRow.property && e.rulecode == "maxValue").value ) || \n   (!isNaN(item) && validationRules.value.findIndex(e => e.attribute == currentRow.property && e.rulecode == "minValue") >= 0 && parseFloat(item) < validationRules.value.find(e => e.attribute == currentRow.property && e.rulecode == "minValue").value) || \n   (!isNaN(item) && validationRules.value.findIndex(e => e.attribute == currentRow.property && e.rulecode == "decimalPlaces") >= 0 && item.split(".")[1]?.length > validationRules.value.find(e => e.attribute == currentRow.property && e.rulecode == "decimalPlaces").value)\n  )\n }}',
                },
                { label: "" },
                { icon: "bold/interface-alert-warning-triangle" },
                { color: "{{ theme.primary }}" },
                { tooltip: "Value does not pass validation rules" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="af708a0a"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (["main_image", "alt_images"].includes(currentRow.property)) {\n    modalImageSelector.show(); //modalImages.show();\n} else if (!["sku", "SK", "error"].includes(currentRow.property)) { // skip setting values for specific properties\n  modalPropertyEdit.show(); \n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs={0}
          waitType="debounce"
        />
        <Event
          id="ab251fac"
          event="clickCell"
          method="setValue"
          params={{ ordered: [{ value: "{{currentRow.property}}" }] }}
          pluginId="editProperty"
          type="state"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="6c118"
        alignment="right"
        backgroundColor={
          '{{ trgtProducts.value[0].SK == "new" ? "#D6F1FC30" : "" }}'
        }
        editable="false"
        format="icon"
        formatOptions={{
          icon: '{{ ["main_image", "alt_images"].includes(currentSourceRow.property) ? "/icon:bold/image-picture-gallery" : ( ["SK", "sku", "error"].includes(currentSourceRow.property) ? "" : "/icon:bold/interface-edit-write-1") }}',
          color:
            '{{ currentSourceRow.property == "main_image" || currentSourceRow.property == "alt_images" ? theme.info : theme.primary }}',
        }}
        groupAggregationMode="none"
        hidden={'{{ trgtProducts.value[0].SK != "new" }}'}
        key="property"
        label=" "
        placeholder="Enter value"
        position="left"
        size={30}
        sortMode="disabled"
        summaryAggregationMode="none"
      >
        <Event
          id="3b44c88a"
          event="clickCell"
          method="setValue"
          params={{ ordered: [{ value: "{{currentRow.property}}" }] }}
          pluginId="editProperty"
          type="state"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="d3dc7232"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "main_image" || currentSourceRow.property == "alt_images") {\n    modalImageSelector.show(); //modalImages.show();\n} else {\n  modalPropertyEdit.show(); \n}',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="5831a"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="selected"
        label="Selected"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      >
        <Event
          id="a1ee98b2"
          event="clickCell"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="submit_product"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="bde45"
        alignment="left"
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        key="Site_2"
        label={
          '{{ trgtProducts.value[1].SK == "pyramyd" ? "Current Value" : trgtProducts.value[1].SK }}'
        }
        placeholder="Enter value"
        position="center"
        size={338}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="30e20458"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\n\nif (_newProduct) {\n  if (["main_image", "alt_images"].includes(currentRow.property)) {\n    modalImageSelector.show(); //modalImages.show();\n  } else if (!["sku", "SK", "error"].includes(currentRow.property)) { // skip setting values for specific properties\n    const index = _products.indexOf(_newProduct);\n    _newProduct[currentRow.property] = item;\n    _products[index] = _newProduct;\n    console.log("_products");\n  \n    await newProduct.setValue(_newProduct);\n    await trgtProducts.setValue(_products);\n    \n    products_to_columns.trigger();\n    console.log("finish");\n  }\n}',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="a963f"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[2].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[2].status == "completed" && trgtProducts.value[2].result == "failed" && trgtProducts.value[2].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="{{ trgtProducts.value.length < 3 }}"
        key="Site_3"
        label={
          '{{ trgtProducts.value[2].SK == "openai" ? "AI Generated" + (trgtProducts.value[1].is_custom_prompt == true ? " (Custom Prompt)" : "")  : trgtProducts.value[2].SK }}'
        }
        placeholder="Enter value"
        position="center"
        size={294}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="88a4e675"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="8b5e4"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[3].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[3].status == "completed" && trgtProducts.value[3].result == "failed" && trgtProducts.value[3].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        editableOptions={{ showStepper: true }}
        format="multilineString"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="average"
        hidden="{{ trgtProducts.value.length < 4 }}"
        key="Site_4"
        label="{{ trgtProducts.value[3].SK }}"
        placeholder="Enter value"
        position="center"
        size={285}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="b5fea51e"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="8ddf2"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[4].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[4].status == "completed" && trgtProducts.value[4].result == "failed" && trgtProducts.value[4].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        editableOptions={{ showStepper: true }}
        format="multilineString"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="average"
        hidden="{{ trgtProducts.value.length < 5 }}"
        key="Site_5"
        label="{{ trgtProducts.value[4].SK }}"
        placeholder="Enter value"
        position="center"
        size={258}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="927af8c2"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="32b78"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[5].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[5].status == "completed" && trgtProducts.value[5].result == "failed" && trgtProducts.value[5].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="{{ trgtProducts.value.length < 6 }}"
        key="Site_6"
        label="{{ trgtProducts.value[5].SK }}"
        placeholder="Enter value"
        position="center"
        size={257}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="7e3a82a2"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="3dde2"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[6].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[6].status == "completed" && trgtProducts.value[6].result == "failed" && trgtProducts.value[6].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        editableOptions={{ showStepper: true }}
        format="multilineString"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="average"
        hidden="{{ trgtProducts.value.length < 7 }}"
        key="Site_7"
        label="{{ trgtProducts.value[6].SK }}"
        placeholder="Enter value"
        position="center"
        size={261}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="b6f5f180"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="8a3e6"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[7].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[7].status == "completed" && trgtProducts.value[7].result == "failed" && trgtProducts.value[7].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="{{ trgtProducts.value.length < 8 }}"
        key="Site_8"
        label="{{ trgtProducts.value[7].SK }}"
        placeholder="Enter value"
        position="center"
        size={241}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="04497074"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="4b98b"
        alignment="left"
        backgroundColor={
          '{{ trgtProducts.value[8].SK == "openai" ? "#4FC62B10" : (trgtProducts.value[8].status == "completed" && trgtProducts.value[8].result == "failed" && trgtProducts.value[8].message != null ? "#ff000010" : "") }}'
        }
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="{{ trgtProducts.value.length < 9 }}"
        key="Site_4"
        label="{{ trgtProducts.value[8].SK }}"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={
          '{{ currentSourceRow.property == "SK" && !item.startsWith("http")\n ? "" : (currentSourceRow.property == "main_image" ? (item.Image != undefined ? item.Image : item) : (currentSourceRow.property == "alt_images" && item != null && item.length > 0 ? "[ " + item.length + " ]": item)) }}'
        }
      >
        <Event
          id="162e6e97"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'if (currentSourceRow.property == "SK" && item.startsWith("http")) {\n  utils.openUrl(item, {newTab: true});\n} else {\n   \n  let _products = trgtProducts.value;\n  let _newProduct = _products.find(e => e.SK == "new");\n\n  if (_newProduct) {\n    if (currentRow.property == "main_image" || currentRow.property == "alt_images") {\n      modalImageSelector.show(); //modalImages.show();\n    } else {\n      const index = _products.indexOf(_newProduct);\n      _newProduct[currentRow.property] = item;\n      _products[index] = _newProduct;\n      console.log("_products");\n    \n      await newProduct.setValue(_newProduct);\n      await trgtProducts.setValue(_products);\n      \n      products_to_columns.trigger();\n      console.log("finish");\n    }\n  }\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Event
        id="902cdc52"
        event="clickCell"
        method="setValue"
        params={{ ordered: [{ value: "{{currentRow.property}}" }] }}
        pluginId="editProperty"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
    <Link
      id="link1"
      marginType="normal"
      text="Cancel and go Back"
      textSize="default"
    >
      <Event
        id="84fbd629"
        event="click"
        method="openApp"
        params={{
          ordered: [
            { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
            {
              options: {
                ordered: [
                  {
                    queryParams: [
                      { ordered: [{ key: "_embed" }, { value: "true" }] },
                    ],
                  },
                ],
              },
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Frame>
</App>
