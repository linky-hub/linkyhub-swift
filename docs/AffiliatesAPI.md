# AffiliatesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**affiliatesList**](AffiliatesAPI.md#affiliateslist) | **GET** /affiliates | People promoting the creator, their sales and what they are owed.
[**affiliatesMarkPaid**](AffiliatesAPI.md#affiliatesmarkpaid) | **POST** /affiliates/{affiliateId}/mark-paid | Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.
[**affiliatesProgramGet**](AffiliatesAPI.md#affiliatesprogramget) | **GET** /affiliates/program | The creator’s affiliate programme terms, or null if they have never run one.
[**affiliatesProgramSet**](AffiliatesAPI.md#affiliatesprogramset) | **PUT** /affiliates/program | Start, change or pause the affiliate programme. Past sales keep the rate they earned at.
[**affiliatesUpdate**](AffiliatesAPI.md#affiliatesupdate) | **PATCH** /affiliates/{affiliateId} | Approve, reject or suspend an affiliate.


# **affiliatesList**
```swift
    open class func affiliatesList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

People promoting the creator, their sales and what they are owed.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// People promoting the creator, their sales and what they are owed.
AffiliatesAPI.affiliatesList() { (response, error) in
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

# **affiliatesMarkPaid**
```swift
    open class func affiliatesMarkPaid(affiliateId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let affiliateId = "affiliateId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.
AffiliatesAPI.affiliatesMarkPaid(affiliateId: affiliateId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **affiliateId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **affiliatesProgramGet**
```swift
    open class func affiliatesProgramGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The creator’s affiliate programme terms, or null if they have never run one.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The creator’s affiliate programme terms, or null if they have never run one.
AffiliatesAPI.affiliatesProgramGet() { (response, error) in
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

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **affiliatesProgramSet**
```swift
    open class func affiliatesProgramSet(affiliatesProgramSetRequest: AffiliatesProgramSetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Start, change or pause the affiliate programme. Past sales keep the rate they earned at.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let affiliatesProgramSetRequest = affiliates_program_set_request(commissionPercent: 123, cookieDays: 123, requiresApproval: false, terms: "terms_example", isActive: false) // AffiliatesProgramSetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Start, change or pause the affiliate programme. Past sales keep the rate they earned at.
AffiliatesAPI.affiliatesProgramSet(affiliatesProgramSetRequest: affiliatesProgramSetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **affiliatesProgramSetRequest** | [**AffiliatesProgramSetRequest**](AffiliatesProgramSetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **affiliatesUpdate**
```swift
    open class func affiliatesUpdate(affiliateId: String, affiliatesUpdateRequest: AffiliatesUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Approve, reject or suspend an affiliate.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let affiliateId = "affiliateId_example" // String | 
let affiliatesUpdateRequest = affiliates_update_request(status: "status_example") // AffiliatesUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Approve, reject or suspend an affiliate.
AffiliatesAPI.affiliatesUpdate(affiliateId: affiliateId, affiliatesUpdateRequest: affiliatesUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **affiliateId** | **String** |  | 
 **affiliatesUpdateRequest** | [**AffiliatesUpdateRequest**](AffiliatesUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

