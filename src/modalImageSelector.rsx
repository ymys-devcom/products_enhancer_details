<ModalFrame
  id="modalImageSelector"
  enableFullBleed={true}
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="fullScreen"
>
  <Header>
    <Text
      id="modalTitle4"
      value="### Product Images ({{/*editProperty.value*/ attributes.value == null || attributes.value.find(e => e.code == editProperty.value) == null ? editProperty.value : attributes.value.find(e => e.code == editProperty.value).name}})"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton4"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
      tooltipText="{{currentProduct.value.link_url}}"
    >
      <Event
        id="f5abd0b2"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalImageSelector"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Container
      id="container9"
      _direction="vertical"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      padding="12px"
      showBody={true}
      showBorder={false}
      showHeader={true}
    >
      <Header>
        <Text
          id="containerTitle9"
          value={
            'Click on the **X** icon in the **New Image(s)** column to remove (all). \n\nClick on on the **<<** icon from other columns (**Current Image(s), AI Suggested, or External Sources**) to copy all to the New Image(s) column.\n\nImages must be **JPG/JPEG/PNG** at least **{{currentProduct.value.is_mp_product ? "900" : "400"}} px** wide and **{{currentProduct.value.is_mp_product ? "500" : "300"}} px** tall and less than **10,000 KB**.'
          }
          verticalAlign="center"
        />
      </Header>
      <View id="c0ffe" viewKey="View 1">
        <ListViewBeta
          id="listView3"
          data="{{trgtProducts.value}}"
          heightType="auto"
          itemWidth="200px"
          layoutType="grid"
          margin="0"
          numColumns="{{trgtProducts.value.length}}"
          padding="0"
        >
          <Container
            id="container4"
            footerPadding="4px 12px"
            headerPadding="4px 12px"
            margin="0"
            padding="0"
            showBorder={false}
            showHeader={true}
            style={{ ordered: [{ headerBackground: "canvas" }] }}
          >
            <Header>
              <Icon
                id="icon4"
                horizontalAlign="center"
                icon={
                  '{{ item.SK == "new" ? "/icon:bold/interface-delete-1" : "/icon:bold/interface-arrows-button-left-double" }}'
                }
                margin="0"
                style={{
                  ordered: [{ background: "canvas" }, { color: "primary" }],
                }}
                styleVariant="background"
                tooltipText={
                  '{{ item.SK == "new" ? "Delete All" : "Copy All to New Image(s)" }}'
                }
              >
                <Event
                  id="a6465d88"
                  event="click"
                  method="run"
                  params={{
                    ordered: [
                      {
                        src: 'let images = (item.alt_images == undefined || item.alt_images == null) ? null : item.alt_images.map( img => Object.assign({}, img));\nlet image = (item.main_image == undefined || item.main_image == null) ? null : Object.assign({}, item.main_image);\nif (item.SK == "new") {\n  images = [];\n  image = null;\n}\n\nlet _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  if (editProperty.value == "main_image") {\n    _newProduct.main_image = image;\n  } else {\n    _newProduct.alt_images = images;\n  }\n  _products[n] = _newProduct;\n  console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}\n',
                      },
                    ],
                  }}
                  pluginId=""
                  type="script"
                  waitMs="0"
                  waitType="debounce"
                />
              </Icon>
              <Text
                id="containerTitle2"
                heightType="fixed"
                overflowType="hidden"
                tooltipText={
                  '{{ item.SK == "new" ? "New Image(s)" : (item.SK == "pyramyd" ? "Current Image(s)" : (item.SK == "openai" ? "AI Suggested" : item.SK)) }}'
                }
                value={
                  '**{{ item.SK == "new" ? "New Image(s)" : (item.SK == "pyramyd" ? "Current Image(s)" : (item.SK == "openai" ? "AI Suggested" : item.SK)) }}**'
                }
                verticalAlign="center"
              />
            </Header>
            <View id="d440f" viewKey="View 1" />
          </Container>
        </ListViewBeta>
        <ListViewBeta
          id="listViewProducts2"
          data="{{trgtProducts.value}}"
          heightType="fill"
          itemWidth="200px"
          layoutType="grid"
          margin="0"
          maxHeight="100vh"
          numColumns="{{trgtProducts.value.length}}"
          padding="0"
        >
          <Include src="./container8.rsx" />
        </ListViewBeta>
      </View>
    </Container>
  </Body>
  <Footer>
    <Button
      id="button9"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Close"
    >
      <Event
        id="f043001c"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalImageSelector"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
