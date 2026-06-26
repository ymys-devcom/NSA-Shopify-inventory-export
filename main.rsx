<App>
  <Include src="./functions.rsx" />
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
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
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
    <Spacer id="spacer1" marginType="normal" />
    <Include src="./src/container1.rsx" />
    <Text
      id="textUplloadedFileName"
      hidden="{{fileUpload.value == null || fileUpload.value.length == 0}}"
      horizontalAlign="right"
      value="File Uploaded: **{{ fileUpload.value[0].name }}**"
      verticalAlign="center"
    />
    <Spacer id="spacer2" marginType="normal" />
    <TextInput
      id="textSearch"
      label=""
      labelPosition="top"
      placeholder="Quick Lookup"
    />
    <Spacer id="spacer3" marginType="normal" />
    <Table
      id="tableStock"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ NSA_Shopify_Inventory_products_get.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="0b8c0"
      rowHeight="small"
      rowSelection="none"
      searchTerm="{{ textSearch.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="20"
    >
      <Column
        id="0b8c0"
        alignment="left"
        editable="false"
        format="string"
        groupAggregationMode="none"
        key="PY_NUM"
        label="PY-Number"
        placeholder="Enter value"
        position="center"
        size={182}
        summaryAggregationMode="none"
      />
      <Column
        id="4e622"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="SAGE_CODE"
        label="Sage Code"
        placeholder="Enter value"
        position="center"
        size={217}
        summaryAggregationMode="none"
      />
      <Column
        id="96598"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="MPN"
        label="MPN"
        placeholder="Enter value"
        position="center"
        size={187}
      />
      <Column
        id="2fc14"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="string"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="UPC"
        label="UPC"
        placeholder="Enter value"
        position="center"
        size={124}
      />
      <Column
        id="8072d"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="FREE_STOCK"
        label="Free Stock"
        placeholder="Enter value"
        position="center"
        size={216.125}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="3c"
        hidden="true"
        icon="bold/interface-download-button-2"
        label="Download"
        type="custom"
      >
        <Event
          id="841924e0"
          enabled=""
          event="clickToolbar"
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
          pluginId="exportFile"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="4d8b4f9e"
          event="clickToolbar"
          method="refresh"
          pluginId="tableStock"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </Frame>
</App>
