<GlobalFunctions>
  <Folder id="Queries">
    <RESTQuery
      id="query_image_upload"
      body={
        '[{"key":"imageFile","value":"{{ file }}","operation":"binary"},{"key":"targetDirectory","value":"{{ subfolder }}","operation":"text"},{"key":"brandCode","value":"{{ brandCode }}","operation":"text"}]'
      }
      bodyType="form-data"
      importedQueryInputs={{
        ordered: [
          { file: "{{ file }}" },
          { subfolder: "{{ subfolder }}" },
          { brandCode: "{{ brand }}" },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="pyr_image_upload"
      playgroundQueryUuid="667258d8-a4b1-4589-855e-4f2d99cf2f36"
      query="image-upload?"
      resourceDisplayName="PYR API Global"
      resourceName="d4fb2736-2940-4638-a099-d72cbb67ecd9"
      runWhenModelUpdates={false}
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      type="POST"
    />
    <RESTQuery
      id="query_enrichment_add"
      body={
        '{\n  "skus": {{ pyNumbers }},\n  "mpProductIds": {{ miraklIDs }}\n}'
      }
      bodyType="raw"
      headers="[]"
      importedQueryInputs={{
        ordered: [
          {
            pyNumbers:
              "{{ !currentProduct.value.is_mp_product ? [currentProduct.value.sku] : [] }}",
          },
          {
            miraklIDs:
              "{{ currentProduct.value.is_mp_product ? [ currentProduct.value.mp_product_id] : []}}",
          },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_enrichment_add"
      playgroundQueryUuid="e404e215-f245-4c1b-b1d8-1f1e7a33598e"
      query="enrich/queue-products"
      resourceDisplayName="PYR API"
      resourceName="a0b2a44f-d4fa-4edd-9add-d373e82fdc3d"
      runWhenModelUpdates={false}
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      type="PUT"
    >
      <Event
        id="92429571"
        event="success"
        method="run"
        params={{
          ordered: [
            { src: 'console.log("API: ", query_enrichment_add.body );' },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </RESTQuery>
    <DynamoQuery
      id="query_product_remove"
      customParameters={
        '{\n    "TableName" : "Products",\n    "Key" : {\n      "PK" : "{{product_upc}}",\n      "SK": "pyramyd"\n    },\n    "ReturnValues" : "NONE"\n}'
      }
      importedQueryInputs={{ ordered: [{ product_upc: "{{ productid }}" }] }}
      isImported={true}
      method="deleteItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_item_remove"
      playgroundQueryUuid="cf3aed71-bf28-45f1-8fd6-dea2a39376c7"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="Products"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_product_add"
      customParameters={
        '{\n    "TableName": "Products",\n    "Item": {{ item }}\n}'
      }
      importedQueryInputs={{ ordered: [{ item: "{{ product }}" }] }}
      isImported={true}
      method="putItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_item_add"
      playgroundQueryUuid="691198a0-08c9-4090-b6e6-242c8a783096"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="Products"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_suppress"
      confirmationMessage="Are you sure you want to suppress {{suppressSite}}?"
      customParameters={
        '{\n    "TableName": "Suppressions",\n    "Item": {\n        "PK": "site",\n        "site": "{{site}}"\n    }\n}'
      }
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      importedQueryInputs={{ ordered: [{ site: "{{suppressSite}}" }] }}
      isImported={true}
      method="putItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_suppressions_add"
      playgroundQueryUuid="463697fe-cba1-444c-ac97-6ae2b50cbef1"
      requireConfirmation={true}
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="Products"
      transformer="// Query results are available as the `data` variable
return data"
      usingCustomParameters={true}
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <SqlQueryUnified
      id="query_attributes"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_attributes_get"
      playgroundQueryUuid="68471d63-983b-4c4f-833c-c883ae8f05d1"
      query={include("./lib/query_attributes.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    >
      <Event
        id="fc3915f9"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="products_to_columns"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </SqlQueryUnified>
    <DynamoQuery
      id="query_status_update"
      customParameters={
        '{\n    "TableName" : "Products",\n    "Key" : {\n      "PK" : "{{product_upc}}" ,\n\t  "SK" : "pyramyd" \n    },\n    "UpdateExpression" : "set #status = :s",\n    "ExpressionAttributeNames": { "#status": "status" },\n    "ExpressionAttributeValues" : { ":s": "{{status}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
      }
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{product_id.value}}" },
          { status: "{{status}}" },
        ],
      }}
      isImported={true}
      method="updateItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_item_update_status"
      playgroundQueryUuid="3e012a9c-3cbf-4eb8-a7f1-27c5ad58340e"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="Products"
      transformer="// Query results are available as the `data` variable
return data"
      usingCustomParameters={true}
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <DynamoQuery
      id="query_add_site"
      customParameters={
        '{\n    "TableName": "Products",\n    "Item": {\n        "PK": "{{product_upc}}",\n        "SK": "{{url}}",\n        "category_ids": {{category_ids}},\n        "is_mp_product": {{is_mp_product}},\n        "status": "new",\n\t\t"type": "manual"\n    }\n}'
      }
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{product_id.value}}" },
          { url: "{{ newSite.value }}" },
          { category_ids: "{{ currentProduct.value.category_ids}}" },
          {
            is_mp_product:
              "{{ currentProduct.value.is_mp_product != undefined ? currentProduct.value.is_mp_product : false}}",
          },
        ],
      }}
      isImported={true}
      method="putItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_item_add_url"
      playgroundQueryUuid="a43861f0-06b8-40d1-b1a5-c9c5f3be0a32"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      table="Products"
      transformer="// Query results are available as the `data` variable
return data"
      usingCustomParameters={true}
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <DynamoQuery
      id="query_product_update"
      customParameters={
        '{\n    "TableName" : "Products",\n    "Key" : {\n      "PK" : "{{product_upc}}" ,\n\t  "SK" : "new" \n    },\n    "UpdateExpression" : "set {{update_expression}}",\n    "ExpressionAttributeNames": {{expression_attribute_names}},\n    "ExpressionAttributeValues" : {{expression_attribute_values}},\n    "ReturnValues" : "ALL_NEW"\n}'
      }
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      ExpressionAttributeValues={'{entity:"product"}'}
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{ product_id.value }}" },
          { update_expression: "{{update_expression.value}}" },
          { expression_attribute_names: "{{update_attribute_names.value}}" },
          { expression_attribute_values: "{{update_attribute_values.value}}" },
        ],
      }}
      isImported={true}
      Key={'{ SK: "product#639966027112", SK: "new"}'}
      method="updateItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_item_update"
      playgroundQueryUuid="886c3505-8e58-4b8e-a6a3-34785e0a18a8"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showFailureToaster={false}
      showSuccessToaster={false}
      table="Products"
      transformer="// Query results are available as the `data` variable
return data"
      UpdateExpression={'{ entity : "e"} '}
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_products_get"
      customParameters={
        '{\n\tTableName: "Products",\n\tKeyConditionExpression: "PK = :p",\n\tExpressionAttributeValues: {":p": "{{product_upc}}"}\n}'
      }
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      importedQueryInputs={{
        ordered: [{ product_upc: "{{product_id.value}}" }],
      }}
      isImported={true}
      playgroundQueryName="product_publisher_item_get"
      playgroundQueryUuid="9e4ee414-74b3-4bce-b90f-b66dfd5ad7c5"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      resourceTypeOverride=""
      retoolVersion="3.52.1"
      table="Products"
      transformer="// Query results are available as the `data` variable
return data"
      usingCustomParameters={true}
    >
      <Event
        id="e11ea3c9"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="process_src_products"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </DynamoQuery>
    <DynamoQuery
      id="query_global_prompt_site"
      customParameters={
        '{\n\tTableName: "Prompts",\n\tKeyConditionExpression: "PK = :c",\n\tExpressionAttributeValues: {":c": "{{code}}"}\n}'
      }
      importedQueryInputs={{ ordered: [{ code: "site" }] }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_prompt_get"
      playgroundQueryUuid="795d369e-68ba-4cf6-9836-31b6d83f0f9b"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      showSuccessToaster={false}
      table="Prompts"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_global_prompt_combine"
      customParameters={
        '{\n\tTableName: "Prompts",\n\tKeyConditionExpression: "PK = :c",\n\tExpressionAttributeValues: {":c": "{{code}}"}\n}'
      }
      importedQueryInputs={{ ordered: [{ code: "combine" }] }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_prompt_get"
      playgroundQueryUuid="795d369e-68ba-4cf6-9836-31b6d83f0f9b"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      showSuccessToaster={false}
      table="Prompts"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_global_prompt_update"
      customParameters={
        '{\n    "TableName" : "Prompts",\n    "Key" : {\n      "PK" : "{{code}}"\n    },\n    "UpdateExpression" : "set #text = :t",\n    "ExpressionAttributeNames": { "#text": "text" },\n    "ExpressionAttributeValues" : { ":t": "{{text}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
      }
      importedQueryInputs={{
        ordered: [{ code: "{{ promptType }}" }, { text: "{{ promptText }}" }],
      }}
      isImported={true}
      method="updateItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_prompt_update"
      playgroundQueryUuid="d5957ec1-3e4e-415a-9bbf-cbb9b2fd397c"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="Prompts"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_ai_prompt_site"
      customParameters="{
   TableName: 'CustomPrompts',
    Key: { PK: '{{product_upc}}', SK: '{{ type }}' },
    ReturnConsumedCapacity: 'NONE'
}
"
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{currentProduct.value.PK}}" },
          { type: "site" },
        ],
      }}
      isImported={true}
      method="getItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_custom_prompt_get"
      playgroundQueryUuid="a496208e-22ef-450d-b425-e7c3e8f31195"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.114.13"
      showFailureToaster={false}
      showSuccessToaster={false}
      table="CustomPrompts"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_ai_prompt_combine"
      customParameters="{
   TableName: 'CustomPrompts',
    Key: { PK: '{{product_upc}}', SK: '{{ type }}' },
    ReturnConsumedCapacity: 'NONE'
}
"
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{currentProduct.value.PK}}" },
          { type: "combine" },
        ],
      }}
      isImported={true}
      method="getItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_custom_prompt_get"
      playgroundQueryUuid="a496208e-22ef-450d-b425-e7c3e8f31195"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.114.13"
      showFailureToaster={false}
      showSuccessToaster={false}
      table="CustomPrompts"
      usingCustomParameters={true}
    />
    <DynamoQuery
      id="query_ai_prompt_update"
      customParameters={
        '{\n    "TableName" : "CustomPrompts",\n    "Key" : {\n      "PK" : "{{product_upc}}",\n      "SK" : "{{type}}"\n    },\n    "UpdateExpression" : "set #text = :t",\n    "ExpressionAttributeNames": { "#text": "text" },\n    "ExpressionAttributeValues" : { ":t": "{{text}}" },\n    "ReturnValues" : "UPDATED_NEW"\n}'
      }
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{ currentProduct.value.PK }}" },
          { type: "{{ promptType /* combine | site */ }}" },
          { text: "{{ promptText }}" },
        ],
      }}
      isImported={true}
      method="updateItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_custom_prompt_update"
      playgroundQueryUuid="c4c1b3eb-0d6e-4da9-bbf3-47e35b53acf7"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.52.1"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="CustomPrompts"
      usingCustomParameters={true}
    />
    <S3Query
      id="query_file_upload"
      actionType="upload"
      isMultiplayerEdited={false}
      resourceDisplayName="S3 or UATCDN"
      resourceName="6af8b819-3510-41b6-8603-ed96c8aae73e"
      resourceTypeOverride=""
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      uploadData="{{ base64Data }}"
      uploadFileName="images{{subfolder}}/{{ filename }}"
      uploadFileType="binary"
    />
    <DynamoQuery
      id="query_ai_prompt_delete"
      customParameters={
        '{\n    "TableName" : "CustomPrompts",\n    "Key" : {\n      "PK" : "{{product_upc}}",\n      "SK" : "{{type}}"\n    }\n}'
      }
      importedQueryInputs={{
        ordered: [
          { product_upc: "{{ currentProduct.value.PK }}" },
          { type: "{{ promptType }}" },
        ],
      }}
      isImported={true}
      method="deleteItem"
      notificationDuration={4.5}
      playgroundQueryName="product_publisher_custom_prompt_delete"
      playgroundQueryUuid="2b166394-0a09-4e01-9ffe-4bdefc5207e3"
      resourceDisplayName="DynamoDB"
      resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      table="CustomPrompts"
      usingCustomParameters={true}
    />
  </Folder>
  <Folder id="Variables">
    <State
      id="validationRules"
      value="{{ attributes.value.flatMap(item =>
  Array.isArray(JSON.parse(item.validationrules))
    ? JSON.parse(item.validationrules).map(rule => ({
        attribute: item.code,
        attributename: item.name,
        rulecode: rule.code,
        value: rule.value,
        message: rule.message
      }))
    : [] // skip items with no rules
) }}"
    />
    <State
      id="imageTitleIndex"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="attributes"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{ formatDataAsArray(query_attributes.data) }}"
    />
    <State
      id="currentProduct"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="newProduct"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="editProperty"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="update_attribute_values"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value={
        '{\n    ":name": "Vertical Pocket",\n    ":status": "processed",\n    ":price": "10",\n\t":entity": "product",\n\t":description": "Mace Brand Chameleon Pepper Spray Desc",\n\t":images": [\n\t\t"https://uat.pyrworkshop.com/images/acc/fe7f393a3bbe4f29a88ff79320210496.png",\n\t\t"https://uat.pyrworkshop.com/images/acc/fe7f393a3bbe4f29a88ff79320210496.png"\n\t]\n}'
      }
    />
    <State
      id="update_attribute_names"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value={
        '{ "#name": "name", "#status": "status", "#entity": "entity",\n"#description": "description",\n"#price": "price", "#images": "images" }'
      }
    />
    <State
      id="update_expression"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="#name = :name, #status = :status, #entity = :entity, #description = :description, #price = :price, #images = :images"
    />
    <State
      id="newSite"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="product_id"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
    />
    <State
      id="products"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{ currentProduct.value == null ? null : Object.keys(currentProduct.value).map(key => {
  const row = { property: key };
  srcProducts.value.forEach((item, index) => {
    row[`Site_${index + 1}`] = item[key] ?? null;
  });
  return row;
})
  }}"
    />
    <State
      id="trgtProducts"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="[]"
    />
    <State
      id="srcProducts"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{query_products_get.data.Items}}"
    />
    <State id="currentImage" value="null" />
  </Folder>
  <JavascriptQuery
    id="update_ai_prompts"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/update_ai_prompts.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="update_prompt_site"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/update_prompt_site.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="update_prompt_combine"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/update_prompt_combine.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="update_global_prompt_site"
    notificationDuration={4.5}
    query={include("./lib/update_global_prompt_site.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="update_global_prompt_combine"
    notificationDuration={4.5}
    query={include("./lib/update_global_prompt_combine.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="process_src_products"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/process_src_products.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="products_to_columns"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/products_to_columns.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="submit_product"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/submit_product.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="site_add"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    notificationDuration={4.5}
    query={include("./lib/site_add.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="product_appove"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/product_appove.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="product_reject"
    confirmationMessage="Are you sure you want to remove this product from the enhancements queue?"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/product_reject.js", "string")}
    requireConfirmation={true}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="product_resubmit"
    confirmationMessage="Are you sure you want to Re-Submit this product for processing? 
Current processing progress will be ignored and new processing job will start from scratch and new new product will appear in the Queue in 5 minutes. "
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/product_resubmit.js", "string")}
    requireConfirmation={true}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="get_more_results"
    notificationDuration={4.5}
    query={include("./lib/get_more_results.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="fetchImageResolution"
    _additionalScope={["myDynamicUrlVariable"]}
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/fetchImageResolution.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="updateImageDescription"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    notificationDuration={4.5}
    query={include("./lib/updateImageDescription.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <Function
    id="transformerStatusColor"
    funcBody={include("./lib/transformerStatusColor.js", "string")}
    runBehavior="debounced"
  />
  <Function
    id="transformerValidationMessage"
    funcBody={include("./lib/transformerValidationMessage.js", "string")}
    runBehavior="debounced"
  />
  <Function
    id="transformerProcessingStatusMessage"
    funcBody={include("./lib/transformerProcessingStatusMessage.js", "string")}
    runBehavior="debounced"
  />
  <JavascriptQuery
    id="updateImage"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/updateImage.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
</GlobalFunctions>
