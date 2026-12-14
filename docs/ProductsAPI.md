# ProductsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**productsCreate**](ProductsAPI.md#productscreate) | **POST** /products | Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).
[**productsDelete**](ProductsAPI.md#productsdelete) | **DELETE** /products/{productId} | Delete a product that has never sold, and its block. Sold products can only be deactivated.
[**productsFilesAdd**](ProductsAPI.md#productsfilesadd) | **POST** /products/{productId}/files | Attach a file buyers receive after paying (multipart, part \&quot;file\&quot;; ≤500 MB).
[**productsFilesDelete**](ProductsAPI.md#productsfilesdelete) | **DELETE** /products/{productId}/files/{assetId} | Remove a delivered file. Buyers who already downloaded it keep their copy.
[**productsGet**](ProductsAPI.md#productsget) | **GET** /products/{productId} | One product in full, with its images and variants.
[**productsList**](ProductsAPI.md#productslist) | **GET** /products | Products, newest first, with prices, images, variants, stock and sales. Paginated.
[**productsMakeCourse**](ProductsAPI.md#productsmakecourse) | **POST** /products/{productId}/course | Turn a product into a course, so buyers get its lessons.
[**productsUpdate**](ProductsAPI.md#productsupdate) | **PATCH** /products/{productId} | Change a product. Only the fields sent change; images replace the whole gallery.


# **productsCreate**
```swift
    open class func productsCreate(productsCreateRequest: ProductsCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: ProductsList200ResponseDataInner?, _ error: Error?) -> Void)
```

Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productsCreateRequest = products_create_request(name: "name_example", description: "description_example", images: [products_create_request_images_inner(url: "url_example", alt: "alt_example")], priceCents: 123, compareAtCents: 123, currency: "currency_example", soldOut: false, allowCustomAmount: false, minimumCents: 123, isPhysical: false, inventory: 123, pageId: "pageId_example", variants: [products_create_request_variants_inner(name: "name_example", sku: "sku_example", priceCents: 123, compareAtCents: 123, inventory: 123, isActive: false)], externalId: "externalId_example") // ProductsCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | Repeating it within 24 hours returns the first product; with a different body, a 409. (optional)

// Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).
ProductsAPI.productsCreate(productsCreateRequest: productsCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **productsCreateRequest** | [**ProductsCreateRequest**](ProductsCreateRequest.md) |  | 
 **idempotencyKey** | **String** | Repeating it within 24 hours returns the first product; with a different body, a 409. | [optional] 

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsDelete**
```swift
    open class func productsDelete(productId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a product that has never sold, and its block. Sold products can only be deactivated.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete a product that has never sold, and its block. Sold products can only be deactivated.
ProductsAPI.productsDelete(productId: productId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsFilesAdd**
```swift
    open class func productsFilesAdd(productId: String, file: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Attach a file buyers receive after paying (multipart, part \"file\"; ≤500 MB).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let file = "file_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Attach a file buyers receive after paying (multipart, part \"file\"; ≤500 MB).
ProductsAPI.productsFilesAdd(productId: productId, file: file, idempotencyKey: idempotencyKey) { (response, error) in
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
 **file** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsFilesDelete**
```swift
    open class func productsFilesDelete(productId: String, assetId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove a delivered file. Buyers who already downloaded it keep their copy.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let assetId = "assetId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove a delivered file. Buyers who already downloaded it keep their copy.
ProductsAPI.productsFilesDelete(productId: productId, assetId: assetId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **assetId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsGet**
```swift
    open class func productsGet(productId: String, completion: @escaping (_ data: ProductsList200ResponseDataInner?, _ error: Error?) -> Void)
```

One product in full, with its images and variants.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 

// One product in full, with its images and variants.
ProductsAPI.productsGet(productId: productId) { (response, error) in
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

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsList**
```swift
    open class func productsList(limit: Int? = nil, cursor: String? = nil, updatedSince: Date? = nil, externalId: String? = nil, completion: @escaping (_ data: ProductsList200Response?, _ error: Error?) -> Void)
```

Products, newest first, with prices, images, variants, stock and sales. Paginated.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let limit = 987 // Int |  (optional)
let cursor = "cursor_example" // String |  (optional)
let updatedSince = Date() // Date |  (optional)
let externalId = "externalId_example" // String |  (optional)

// Products, newest first, with prices, images, variants, stock and sales. Paginated.
ProductsAPI.productsList(limit: limit, cursor: cursor, updatedSince: updatedSince, externalId: externalId) { (response, error) in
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
 **limit** | **Int** |  | [optional] 
 **cursor** | **String** |  | [optional] 
 **updatedSince** | **Date** |  | [optional] 
 **externalId** | **String** |  | [optional] 

### Return type

[**ProductsList200Response**](ProductsList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsMakeCourse**
```swift
    open class func productsMakeCourse(productId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Turn a product into a course, so buyers get its lessons.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Turn a product into a course, so buyers get its lessons.
ProductsAPI.productsMakeCourse(productId: productId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **productsUpdate**
```swift
    open class func productsUpdate(productId: String, productsUpdateRequest: ProductsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: ProductsList200ResponseDataInner?, _ error: Error?) -> Void)
```

Change a product. Only the fields sent change; images replace the whole gallery.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let productId = "productId_example" // String | 
let productsUpdateRequest = products_update_request(name: "name_example", description: "description_example", images: [products_create_request_images_inner(url: "url_example", alt: "alt_example")], priceCents: 123, compareAtCents: 123, currency: "currency_example", soldOut: false, allowCustomAmount: false, minimumCents: 123, isPhysical: false, isActive: false, externalId: "externalId_example") // ProductsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change a product. Only the fields sent change; images replace the whole gallery.
ProductsAPI.productsUpdate(productId: productId, productsUpdateRequest: productsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **productsUpdateRequest** | [**ProductsUpdateRequest**](ProductsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

