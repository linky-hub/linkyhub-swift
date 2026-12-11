# VariantsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**variantsCreate**](VariantsAPI.md#variantscreate) | **POST** /products/{productId}/variants | Add a size, colour or other option. Buyers must then pick one at checkout.
[**variantsDelete**](VariantsAPI.md#variantsdelete) | **DELETE** /variants/{variantId} | Delete a variant. Past orders keep their amounts.
[**variantsInventory**](VariantsAPI.md#variantsinventory) | **PUT** /variants/{variantId}/inventory | Set one variant’s stock; null means untracked.
[**variantsUpdate**](VariantsAPI.md#variantsupdate) | **PATCH** /variants/{variantId} | Change a variant’s name, SKU, price, stock, order or availability.


# **variantsCreate**
```swift
    open class func variantsCreate(productId: String, productsCreateRequestVariantsInner: ProductsCreateRequestVariantsInner, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Add a size, colour or other option. Buyers must then pick one at checkout.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let productsCreateRequestVariantsInner = products_create_request_variants_inner(name: "name_example", sku: "sku_example", priceCents: 123, compareAtCents: 123, inventory: 123, isActive: false) // ProductsCreateRequestVariantsInner | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Add a size, colour or other option. Buyers must then pick one at checkout.
VariantsAPI.variantsCreate(productId: productId, productsCreateRequestVariantsInner: productsCreateRequestVariantsInner, idempotencyKey: idempotencyKey) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **productId** | **String** |  | 
 **productsCreateRequestVariantsInner** | [**ProductsCreateRequestVariantsInner**](ProductsCreateRequestVariantsInner.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **variantsDelete**
```swift
    open class func variantsDelete(variantId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a variant. Past orders keep their amounts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let variantId = "variantId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete a variant. Past orders keep their amounts.
VariantsAPI.variantsDelete(variantId: variantId, idempotencyKey: idempotencyKey) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **variantId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **variantsInventory**
```swift
    open class func variantsInventory(variantId: String, inventorySetRequest: InventorySetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Set one variant’s stock; null means untracked.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let variantId = "variantId_example" // String | 
let inventorySetRequest = inventory_set_request(inventory: 123) // InventorySetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Set one variant’s stock; null means untracked.
VariantsAPI.variantsInventory(variantId: variantId, inventorySetRequest: inventorySetRequest, idempotencyKey: idempotencyKey) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **variantId** | **String** |  | 
 **inventorySetRequest** | [**InventorySetRequest**](InventorySetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **variantsUpdate**
```swift
    open class func variantsUpdate(variantId: String, variantsUpdateRequest: VariantsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a variant’s name, SKU, price, stock, order or availability.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let variantId = "variantId_example" // String | 
let variantsUpdateRequest = variants_update_request(name: "name_example", sku: "sku_example", priceCents: 123, compareAtCents: 123, inventory: 123, isActive: false, position: 123) // VariantsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change a variant’s name, SKU, price, stock, order or availability.
VariantsAPI.variantsUpdate(variantId: variantId, variantsUpdateRequest: variantsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **variantId** | **String** |  | 
 **variantsUpdateRequest** | [**VariantsUpdateRequest**](VariantsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

