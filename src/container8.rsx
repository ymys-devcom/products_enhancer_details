<Container
  id="container8"
  _align="center"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
>
  <Header>
    <Text
      id="containerTitle8"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="fffac" viewKey="View 1">
    <Image
      id="mainImage2"
      hidden={
        '{{editProperty.value != "main_image" || item.main_image == null || (item.main_image.Image == undefined || (item.main_image.Image != undefined && item.main_image.Image == null)) /*|| item.main_image.endsWith("webp")*/ }}'
      }
      horizontalAlign="center"
      src={
        '{{ item.main_image != null && \n  ((item.main_image.Image == undefined && item.main_image.endsWith("webp")) ||\n   (item.main_image.Image != undefined && item.main_image.Image.endsWith("webp"))) ? "https://uat.pyrworkshop.com/images/corupted/corrupted-image.jpg" : (item.main_image.Image == undefined ? item.main_image : item.main_image.Image)}}'
      }
      style={{
        ordered: [{ borderColor: '{{ theme.surfaceSecondaryBorder + "50"}}' }],
      }}
      tooltipText={
        '{{ textCurrentSK.value == "new" ? "Edit image" : "Open image in new tab" }}'
      }
    >
      <Event
        id="d307be77"
        enabled={'{{ textCurrentSK.value == "new" }}'}
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "const img = item.main_image;\nif (img) {\n  img.isMainImage = true;\n  currentImage.setValue(img);\n  modalImageEdit.show();  \n}\n",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="478d5dbb"
        enabled={'{{ textCurrentSK.value != "new" }}'}
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: "{{item.main_image.Image == undefined ? item.main_image : item.main_image.Image}}",
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Image>
    <Text
      id="textCurrentSK"
      hidden="true"
      style={{ ordered: [] }}
      value="{{ item.SK }}"
      verticalAlign="center"
    />
    <Text
      id="dimentions"
      hidden={
        '{{editProperty.value != "main_image" \n || item.main_image.Image == undefined || item.main_image.Width == null || item.main_image.Height == null}}'
      }
      imageWidth="fill"
      overflowType="hidden"
      style={{
        ordered: [
          {
            background:
              "{{item.main_image.Width < (currentProduct.value.is_mp_product ? 900 : 400) || item.main_image.Height < (currentProduct.value.is_mp_product ? 500 : 300) || (item.main_image.Size != null && item.main_image.mage > 10000000) ? theme.danger : theme.canvas }}",
          },
        ],
      }}
      value="{{item.main_image.Width}} x {{item.main_image.Height}} px - {{formatBytes(item.main_image.Size)}}"
      verticalAlign="center"
    />
    <Text
      id="warning"
      hidden={
        '{{editProperty.value != "main_image" \n || item.main_image == null || !(typeof item.main_image == "string" && item.main_image.endsWith("webp")) || !(item.main_image.Image != undefined && item.main_image.Image.endsWith("webp")) }}'
      }
      style={{ ordered: [{ color: "danger" }] }}
      value="⚠️ **Image format not supported**"
      verticalAlign="center"
    />
    <ListViewBeta
      id="listViewAltImages"
      _primaryKeys=""
      data="{{item.alt_images}}"
      heightType="auto"
      hidden={
        '{{editProperty.value != "alt_images" || item.alt_images.length == 0}}'
      }
      itemWidth="200px"
      margin="0"
      numColumns={3}
      padding="0"
    >
      <Include src="./container13.rsx" />
    </ListViewBeta>
    <Link
      id="link6"
      allowWrap={true}
      hidden={
        '{{editProperty.value != "main_image" || item.main_image == null || (item.main_image.Image == undefined || (item.main_image.Image != undefined && item.main_image.Image == null)) /*|| item.main_image.endsWith("webp")*/ }}'
      }
      iconBefore={
        '{{ textCurrentSK.value == "new" ? "/icon:bold/interface-delete-1" : "/icon:bold/interface-arrows-button-left-double" }}'
      }
      showUnderline="hover"
      text={'{{ textCurrentSK.value == "new" ? "Delete" : "Use Image" }}'}
      textSize="default"
    >
      <Event
        id="843d2a5c"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'let _products = trgtProducts.value;\nlet _newProduct = _products.find(e => e.SK == "new");\n\nlet images = _products.find(e => e.SK == textCurrentSK.value).alt_images;\nlet image = _products.find(e => e.SK == textCurrentSK.value).main_image;\n\nif (textCurrentSK.value == "new") {\n  images = [];\n  image = null;\n}\n\nif (_newProduct) {\n  const n = _products.indexOf(_newProduct);\n  if (editProperty.value == "main_image") {\n    _newProduct.main_image = (image == undefined || image == null) ? null : Object.assign({}, image);\n  } else {\n    _newProduct.alt_images = (images == undefined || images == null) ? null : images.map( img => Object.assign({}, img));\n  }\n  _products[n] = _newProduct;\n  //console.log("_products", _products);\n\n  await newProduct.setValue(_newProduct);\n  await trgtProducts.setValue(_products);\n  \n  products_to_columns.trigger();\n  // console.log("finish");\n}\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </View>
</Container>
