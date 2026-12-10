# ExperimentsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**experimentsCreate**](ExperimentsAPI.md#experimentscreate) | **POST** /experiments | Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.
[**experimentsDelete**](ExperimentsAPI.md#experimentsdelete) | **DELETE** /experiments/{experimentId} | Delete a test and its numbers. The block keeps its current settings.
[**experimentsList**](ExperimentsAPI.md#experimentslist) | **GET** /experiments | A/B tests on the main page, each variant with impressions, conversions and rate.
[**experimentsPromote**](ExperimentsAPI.md#experimentspromote) | **POST** /experiments/{experimentId}/promote | Make a variant the block’s real settings and stop the test.
[**experimentsStart**](ExperimentsAPI.md#experimentsstart) | **POST** /experiments/{experimentId}/start | Start (or resume) showing the variants to visitors.
[**experimentsStop**](ExperimentsAPI.md#experimentsstop) | **POST** /experiments/{experimentId}/stop | Stop the test; every visitor sees the block as it is.
[**experimentsUpdateVariant**](ExperimentsAPI.md#experimentsupdatevariant) | **PATCH** /experiments/variants/{variantId} | Change a variant’s block settings and its share of traffic.


# **experimentsCreate**
```swift
    open class func experimentsCreate(experimentsCreateRequest: ExperimentsCreateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let experimentsCreateRequest = experiments_create_request(blockId: "blockId_example", name: "name_example") // ExperimentsCreateRequest | 

// Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.
ExperimentsAPI.experimentsCreate(experimentsCreateRequest: experimentsCreateRequest) { (response, error) in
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
 **experimentsCreateRequest** | [**ExperimentsCreateRequest**](ExperimentsCreateRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **experimentsDelete**
```swift
    open class func experimentsDelete(experimentId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a test and its numbers. The block keeps its current settings.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let experimentId = "experimentId_example" // String | 

// Delete a test and its numbers. The block keeps its current settings.
ExperimentsAPI.experimentsDelete(experimentId: experimentId) { (response, error) in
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
 **experimentId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **experimentsList**
```swift
    open class func experimentsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

A/B tests on the main page, each variant with impressions, conversions and rate.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// A/B tests on the main page, each variant with impressions, conversions and rate.
ExperimentsAPI.experimentsList() { (response, error) in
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

# **experimentsPromote**
```swift
    open class func experimentsPromote(experimentId: String, experimentsPromoteRequest: ExperimentsPromoteRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Make a variant the block’s real settings and stop the test.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let experimentId = "experimentId_example" // String | 
let experimentsPromoteRequest = experiments_promote_request(variantId: "variantId_example") // ExperimentsPromoteRequest | 

// Make a variant the block’s real settings and stop the test.
ExperimentsAPI.experimentsPromote(experimentId: experimentId, experimentsPromoteRequest: experimentsPromoteRequest) { (response, error) in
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
 **experimentId** | **String** |  | 
 **experimentsPromoteRequest** | [**ExperimentsPromoteRequest**](ExperimentsPromoteRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **experimentsStart**
```swift
    open class func experimentsStart(experimentId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Start (or resume) showing the variants to visitors.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let experimentId = "experimentId_example" // String | 

// Start (or resume) showing the variants to visitors.
ExperimentsAPI.experimentsStart(experimentId: experimentId) { (response, error) in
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
 **experimentId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **experimentsStop**
```swift
    open class func experimentsStop(experimentId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Stop the test; every visitor sees the block as it is.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let experimentId = "experimentId_example" // String | 

// Stop the test; every visitor sees the block as it is.
ExperimentsAPI.experimentsStop(experimentId: experimentId) { (response, error) in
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
 **experimentId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **experimentsUpdateVariant**
```swift
    open class func experimentsUpdateVariant(variantId: String, experimentsUpdateVariantRequest: ExperimentsUpdateVariantRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a variant’s block settings and its share of traffic.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let variantId = "variantId_example" // String | 
let experimentsUpdateVariantRequest = experiments_updateVariant_request(settings: 123, weight: 123) // ExperimentsUpdateVariantRequest | 

// Change a variant’s block settings and its share of traffic.
ExperimentsAPI.experimentsUpdateVariant(variantId: variantId, experimentsUpdateVariantRequest: experimentsUpdateVariantRequest) { (response, error) in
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
 **experimentsUpdateVariantRequest** | [**ExperimentsUpdateVariantRequest**](ExperimentsUpdateVariantRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

