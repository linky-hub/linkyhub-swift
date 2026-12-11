# BumpsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bumpsCreate**](BumpsAPI.md#bumpscreate) | **POST** /bumps | Offer one of the creator’s products as a checkout add-on.
[**bumpsDelete**](BumpsAPI.md#bumpsdelete) | **DELETE** /bumps/{bumpId} | Delete an order bump.
[**bumpsList**](BumpsAPI.md#bumpslist) | **GET** /bumps | Order bumps: discounted add-ons offered at checkout.
[**bumpsUpdate**](BumpsAPI.md#bumpsupdate) | **PATCH** /bumps/{bumpId} | Switch an order bump on or off.


# **bumpsCreate**
```swift
    open class func bumpsCreate(bumpsCreateRequest: BumpsCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Offer one of the creator’s products as a checkout add-on.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let bumpsCreateRequest = bumps_create_request(productId: "productId_example", headline: "headline_example", description: "description_example", discountPercent: 123) // BumpsCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Offer one of the creator’s products as a checkout add-on.
BumpsAPI.bumpsCreate(bumpsCreateRequest: bumpsCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **bumpsCreateRequest** | [**BumpsCreateRequest**](BumpsCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bumpsDelete**
```swift
    open class func bumpsDelete(bumpId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete an order bump.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let bumpId = "bumpId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete an order bump.
BumpsAPI.bumpsDelete(bumpId: bumpId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **bumpId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bumpsList**
```swift
    open class func bumpsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Order bumps: discounted add-ons offered at checkout.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Order bumps: discounted add-ons offered at checkout.
BumpsAPI.bumpsList() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bumpsUpdate**
```swift
    open class func bumpsUpdate(bumpId: String, discountsUpdateRequest: DiscountsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Switch an order bump on or off.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let bumpId = "bumpId_example" // String | 
let discountsUpdateRequest = discounts_update_request(isActive: false) // DiscountsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Switch an order bump on or off.
BumpsAPI.bumpsUpdate(bumpId: bumpId, discountsUpdateRequest: discountsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **bumpId** | **String** |  | 
 **discountsUpdateRequest** | [**DiscountsUpdateRequest**](DiscountsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

