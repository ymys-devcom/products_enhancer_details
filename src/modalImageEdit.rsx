<ModalFrame
  id="modalImageEdit"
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
    <Text id="modalTitle8" value="### Edit Image" verticalAlign="center" />
    <Button
      id="modalCloseButton8"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="1ff8405d"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalImageEdit"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Divider
      id="divider2"
      style={{ ordered: [{ color: "surfacePrimaryBorder" }] }}
    />
    <Text
      id="text14"
      value="**Spurce Image:** {{ currentImage.value.Width }} x {{ currentImage.value.Height }} px - {{ formatBytes(currentImage.value.Size) }}"
      verticalAlign="center"
    />
    <Text
      id="text15"
      value={
        '**New Image:** {{ imageCropper.size.split("x")[0] }} x {{ imageCropper.size.split("x")[1] }} px - {{ formatBytes(getBase64ImageSize(imageCropper.base64Url)) }}'
      }
      verticalAlign="center"
    />
  </Header>
  <Body>
    <DynamicWidget_ImageCropperProductionNew_CropperImage
      id="imageCropper"
      aspectRatio="4:3"
      background
      color="#ffffff"
      base64Url=""
      collectionUuid="18dffb0b-c927-4cc4-b73b-ab92fa4dfa61"
      exportFormat="jpeg"
      file
      name={null}
      heightType="fixed"
      image="{{ currentImage.value.Image }}"
      show_buttons_bar="true"
      show_download_button="true"
      show_image_settings={false}
      size="1600x1200"
      zoom
      in
      step="1.1"
      zoom
      out
      step="0.9"
    />
  </Body>
  <Footer>
    <Button id="button18" text="Save">
      <Event
        id="1638a04b"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="updateImage"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button19"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Cancel"
    >
      <Event
        id="ec078b55"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalImageEdit"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Link id="link9" text="Reset Image">
      <Event
        id="e28476d5"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'async function delay(ms) {\n  return new Promise((resolve) => setTimeout(resolve, ms));\n}\n\nconst tempImage = currentImage.value;\nconst tempURL = currentImage.value.Image;\ntempImage.Image = "";\nawait currentImage.setValue(tempImage);\nawait delay(500);\ntempImage.Image = tempURL;\nawait currentImage.setValue(tempImage); \nconsole.log("image reset");',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Footer>
</ModalFrame>
