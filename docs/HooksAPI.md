# HooksAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hooksList**](HooksAPI.md#hookslist) | **GET** /hooks | Event subscriptions (REST hooks and Google Sheets) on this account.
[**hooksSubscribe**](HooksAPI.md#hookssubscribe) | **POST** /hooks | Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.
[**hooksUnsubscribe**](HooksAPI.md#hooksunsubscribe) | **DELETE** /hooks/{hookId} | Remove an event subscription.


# **hooksList**
```swift
    open class func hooksList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Event subscriptions (REST hooks and Google Sheets) on this account.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Event subscriptions (REST hooks and Google Sheets) on this account.
HooksAPI.hooksList() { (response, error) in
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

# **hooksSubscribe**
```swift
    open class func hooksSubscribe(hooksSubscribeRequest: HooksSubscribeRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let hooksSubscribeRequest = hooks_subscribe_request(url: "url_example", events: ["events_example"], source: "source_example") // HooksSubscribeRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.
HooksAPI.hooksSubscribe(hooksSubscribeRequest: hooksSubscribeRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **hooksSubscribeRequest** | [**HooksSubscribeRequest**](HooksSubscribeRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hooksUnsubscribe**
```swift
    open class func hooksUnsubscribe(hookId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove an event subscription.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let hookId = "hookId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove an event subscription.
HooksAPI.hooksUnsubscribe(hookId: hookId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **hookId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

