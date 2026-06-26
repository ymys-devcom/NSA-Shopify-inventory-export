<Container
  id="container1"
  _gap="0px"
  _justify="end"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <Text
      id="containerTitle1"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="92938" viewKey="View 1">
    <Button
      id="button2"
      iconBefore="bold/programming-cloud-download-alternate"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Download Shopify Template"
    >
      <Event
        id="c0b15fa1"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: "https://admin.shopify.com/store/nielsen-specialty-ammo/products/inventory?start=MQ%3D%3D&location_id=18228495&selectedColumns=VARIANT_NAME%2CSKU%2CON_HAND_QUANTITY%2CINCOMING_QUANTITY",
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Text
      id="text1"
      marginType="normal"
      value="## Inventory Export for NSA Shopify"
      verticalAlign="center"
    />
    <Button
      id="button1"
      disabled="{{ fileUpload.value.length == 0 }}"
      iconBefore="bold/interface-download-button-2"
      style={{ ordered: [] }}
      text="Create Shopify Import File"
    >
      <Event
        id="0c1e0b6a"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="exportFile"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <FileButton
      id="fileUpload"
      _isUpgraded={true}
      accept="['csv']"
      iconBefore="bold/programming-browser-search"
      maxCount={20}
      maxSize="250mb"
      parseFiles={true}
      styleVariant="outline"
      text="Upload Shopify Template"
    >
      <Event
        id="f0712d7e"
        event="parse"
        method="run"
        params={{
          ordered: [
            { src: "//localStorage.setValue('fullProductList', null);\n\n" },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </FileButton>
  </View>
</Container>
