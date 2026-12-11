# SubscribersAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**subscribersDelete**](SubscribersAPI.md#subscribersdelete) | **DELETE** /subscribers/{subscriberId} | Remove someone from the email list.
[**subscribersExport**](SubscribersAPI.md#subscribersexport) | **GET** /subscribers/export | The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.
[**subscribersList**](SubscribersAPI.md#subscriberslist) | **GET** /subscribers | Email subscribers, 50 a page, optionally searched by email or name.


# **subscribersDelete**
```swift
    open class func subscribersDelete(subscriberId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove someone from the email list.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let subscriberId = "subscriberId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove someone from the email list.
SubscribersAPI.subscribersDelete(subscriberId: subscriberId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **subscriberId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **subscribersExport**
```swift
    open class func subscribersExport(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.
SubscribersAPI.subscribersExport() { (response, error) in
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

# **subscribersList**
```swift
    open class func subscribersList(page: Int? = nil, search: String? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Email subscribers, 50 a page, optionally searched by email or name.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let page = 987 // Int |  (optional)
let search = "search_example" // String |  (optional)

// Email subscribers, 50 a page, optionally searched by email or name.
SubscribersAPI.subscribersList(page: page, search: search) { (response, error) in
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
 **page** | **Int** |  | [optional] 
 **search** | **String** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

