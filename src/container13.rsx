<Container
  id="container13"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  heightType="fixed"
  hidden=""
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
>
  <Header>
    <Text
      id="containerTitle13"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="6999e" viewKey="View 1">
    <Image
      id="image2"
      fit="contain"
      heightType="fill"
      horizontalAlign="center"
      src={'{{item ? item.Image : "" }}'}
      style={{
        map: { borderColor: '{{ theme.surfaceSecondaryBorder + "50"}}' },
      }}
      tooltipText={
        '{{ textCurrentSK.value == "new" ? "Edit image" : "Open image in new tab" }}'
      }
    >
      <Event
        id="8d2c50dc"
        enabled={'{{ textCurrentSK.value != "new" }}'}
        event="click"
        method="openUrl"
        params={{
          ordered: [
            { url: "{{item.Image}}" },
            { options: { ordered: [{ newTab: true }] } },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="2b8486ea"
        enabled={'{{ textCurrentSK.value == "new" }}'}
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "const img = item;\nif (img) {\n  img.isMainImage = false;\n  img.index = i;\n  currentImage.setValue(img);\n  modalImageEdit.show();  \n}",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Image>
    <Text
      id="dimentionsList"
      hidden="{{item.Width == null || item.Height == null}}"
      overflowType="hidden"
      style={{
        ordered: [
          {
            background:
              "{{item.Width < (currentProduct.value.is_mp_product ? 900 : 400) || item.Height < (currentProduct.value.is_mp_product ? 500 : 300) || (item.Size != null && item.Image > 10000000) ? theme.danger : theme.canvas }}",
          },
        ],
      }}
      value="{{item.Width}} x {{item.Height}} px - {{formatBytes(item.Size)}}"
      verticalAlign="center"
    />
    <Text
      id="warningList"
      hidden={
        '{{ item.Image == null || !(item.Image != undefined && item.Image.endsWith("webp")) }}'
      }
      style={{ ordered: [{ color: "danger" }] }}
      value="⚠️ **Image format not supported**"
      verticalAlign="center"
    />
    <Link
      id="link7"
      allowWrap={true}
      hidden={'{{textCurrentSK.value != "new"}}'}
      iconBefore="bold/interface-edit-write-1"
      showUnderline="hover"
      style={{
        ordered: [
          { text: "rgba(0, 0, 0, 1)" },
          { hoverText: "primary" },
          { icon: "primary" },
        ],
      }}
      text={
        '{{item.Description == null || item.Description.trim() == "" ? "--" : item.Description }}'
      }
      textSize="default"
      tooltipText="Edit Description"
    >
      <Event
        id="76dab41b"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "await imageTitleIndex.setValue(i);\nmodalImageTitle.show();",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Text
      id="text12"
      hidden={'{{textCurrentSK.value == "new"}}'}
      value={'{{item.Description != null ? item.Description : "--" }}'}
      verticalAlign="center"
    />
    <Link
      id="link8"
      allowWrap={true}
      hidden=""
      iconBefore={
        '{{ textCurrentSK.value == "new" ? "/icon:bold/interface-delete-1" : "/icon:bold/interface-arrows-button-left-double" }}'
      }
      showUnderline="hover"
      text={'{{ textCurrentSK.value == "new" ? "Delete" : "Use Image" }}'}
      textSize="default"
    >
      <Event
        id="0b87fee8"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\nlet newImages = _newProduct.alt_images ?? [];\n//let image = _products.find(e => e.SK == textCurrentSK.value).alt_images[i];\n\nif (textCurrentSK.value == "new") { // new value -> delete item\n  newImages = newImages.filter(e => !(e.Image == item.Image && e.Description == item.Description));\n  //utils.showNotification({description: item.Description + " i: " + i});\n  //console.log("removed, " + i);  \n} else {\n  //console.log("add, " + i );\n  let image = newImages.find(e => e.Image == item.Image /*&& e.Description == item.Description*/);\n  //console.log(image);\n  if (image != null) { // add item\n    newImages[newImages.indexOf(image)] = item;\n    //console.log(newImages[newImages.indexOf(image)]);\n  } else {\n    newImages.push(item);\n  }\n}\n\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  _newProduct.alt_images = newImages.map( img => Object.assign({}, img));\n  _products[n] = _newProduct;\n  //console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Spacer id="spacer10" />
  </View>
</Container>
