<ModalFrame
  id="modalImages"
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
  size="fullScreen"
  style={{ ordered: [] }}
>
  <Header>
    <Text
      id="modalTitle3"
      value="### Product Images ({{/*editProperty.value*/ attributes.value == null || attributes.value.find(e => e.code == editProperty.value) == null ? editProperty.value : attributes.value.find(e => e.code == editProperty.value).name}})"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton3"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="0a7dd939"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalImages"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text5"
      value="Click on an image in the **New Image(s)** column to remove it or click on the **X** icon to remove all. 

Click on any image from other columns (**Current Image(s), AI Suggested, or External Sources**) to copy it to the New Image(s) column or click on the **<<** icon to copy all."
      verticalAlign="center"
    />
    <Divider
      id="divider1"
      style={{ ordered: [{ color: "rgb(224, 224, 224)" }] }}
      textSize="default"
    />
    <Spacer id="spacer6" />
    <ListViewBeta
      id="listViewProducts"
      data="{{trgtProducts.value}}"
      itemWidth="200px"
      layoutType="grid"
      margin="0"
      numColumns="{{trgtProducts.value.length}}"
      padding="0"
    >
      <IconText
        id="iconText1"
        altText={'{{ item.SK == "new" ? "Reset" : "Copy to New" }}'}
        icon={
          '{{ item.SK == "new" ? "/icon:bold/interface-delete-1" : "/icon:bold/interface-arrows-button-left-double" }}'
        }
        style={{
          ordered: [{ background: "canvas" }, { iconColor: "primary" }],
        }}
        text={
          '{{ item.SK == "new" ? "New Image(s)" : (item.SK == "pyramyd" ? "Current Image(s)" : (item.SK == "openai" ? "AI Suggested" : item.SK)) }}'
        }
        textSize="default"
        tooltipText={
          '{{ ["new", "pyramyd", "openai"].includes(item.SK) ? "" : item.SK }}'
        }
      >
        <Event
          id="9ee28ae2"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'let images = item.alt_images;\nlet image = item.main_image;\nif (item.SK == "new") {\n  images = [];\n  image = null;\n}\n\nlet _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  if (editProperty.value == "main_image") {\n    _newProduct.main_image = image;\n  } else {\n    _newProduct.alt_images = images;\n  }\n  _products[n] = _newProduct;\n  console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </IconText>
      <Image
        id="mainImage"
        hidden={
          '{{editProperty.value != "main_image" || item.main_image == null /*|| item.main_image.endsWith("webp")*/ }}'
        }
        horizontalAlign="center"
        src={
          '{{ item.main_image != null && item.main_image.endsWith("webp") ? "https://uat.pyrworkshop.com/images/corupted/corrupted-image.jpg" : item.main_image}}'
        }
        style={{
          ordered: [
            { borderColor: '{{ theme.surfaceSecondaryBorder + "50"}}' },
          ],
        }}
        tooltipText="{{item.main_image}}"
      >
        <Event
          id="2f588646"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nlet newImage = _newProduct.main_image;\n\nif (i == 0 /*&& listViewProducts.data[i].SK == "new"*/) { // new value -> delete item\n  newImage = null;\n  //utils.showNotification({description: item.Description + " i: " + i});\n  //console.log("removed, " + i);  \n} else { // add item\n  //console.log("added, " + i);\n  newImage = item.main_image;\n}\n//console.log("newImages",newImages);\n\n//let p = trgtProducts.value.find(e => e.alt_images.includes(item));\n//utils.showNotification({description: p ? p.SK : null});\n//utils.showNotification({description: item.Description + " i: " + i});\n//utils.showNotification({description: imageGrid3.data.indexOf(item)});\n\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  _newProduct.main_image = newImage;\n  _products[n] = _newProduct;\n  console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Image>
      <ImageGrid
        id="imageGrid"
        aspectRatio=""
        captionByIndex={
          '{{ item.Image == null || item.Image.endsWith("webp") ? "⚠️ Image format not supported" : (item.Description ? item.Description : "") /* + "\\n" + " (" + 1200 + " x " + 1100 + " px)" */}}'
        }
        columnCount={3}
        columnMinWidth="150"
        columnType="responsive"
        data="{{item.alt_images}}"
        hidden={'{{ editProperty.value != "alt_images" }}'}
        hiddenByIndex={
          '{{ false && (item.Image == null || item.Image.endsWith("webp")) }}'
        }
        srcByIndex={
          '{{item.Image == null || item.Image.endsWith("webp") ? "https://uat.pyrworkshop.com/images/corupted/corrupted-image.jpg" : item.Image }}'
        }
        style={{
          ordered: [
            { borderColor: '{{ theme.surfaceSecondaryBorder + "50"}}' },
          ],
        }}
        tooltipByIndex={
          '{{ item.Image == undefined ? "Bad URL" : item.Image }}'
        }
      >
        <Event
          id="fbc0e42d"
          event="click"
          method="run"
          params={{
            ordered: [
              {
                src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nlet newImages = _newProduct.alt_images;\n\nif (i == 0 /*&& listViewProducts.data[i].SK == "new"*/) { // new value -> delete item\n  newImages = newImages.filter(e => !(e.Image == item.Image && e.Description == item.Description));\n  //utils.showNotification({description: item.Description + " i: " + i});\n  //console.log("removed, " + i);  \n} else if (!newImages.find(e => e.Image == item.Image && e.Description == item.Description)) { // add item\n  //console.log("added, " + i);\n  newImages.push(item);\n}\n//console.log("newImages",newImages);\n\n//let p = trgtProducts.value.find(e => e.alt_images.includes(item));\n//utils.showNotification({description: p ? p.SK : null});\n//utils.showNotification({description: item.Description + " i: " + i});\n//utils.showNotification({description: imageGrid3.data.indexOf(item)});\n\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  _newProduct.alt_images = newImages;\n  _products[n] = _newProduct;\n  console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </ImageGrid>
      <Text
        id="text4"
        hidden={
          '{{ editProperty.value != "main_image" \n || item.main_image == null || !item.main_image.endsWith("webp") }}'
        }
        style={{ ordered: [{ color: "danger" }] }}
        value="⚠️ **Image format not supported**"
        verticalAlign="center"
      />
    </ListViewBeta>
  </Body>
  <Footer>
    <Button
      id="button5"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Close"
    >
      <Event
        id="07198e3e"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalImages"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
