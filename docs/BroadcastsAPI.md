# BroadcastsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**broadcastsCancel**](BroadcastsAPI.md#broadcastscancel) | **POST** /broadcasts/{broadcastId}/cancel | Stop a broadcast that has not started going out.
[**broadcastsCreate**](BroadcastsAPI.md#broadcastscreate) | **POST** /broadcasts | Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.
[**broadcastsGet**](BroadcastsAPI.md#broadcastsget) | **GET** /broadcasts/{broadcastId} | One email broadcast with its message and delivery counts.
[**broadcastsList**](BroadcastsAPI.md#broadcastslist) | **GET** /broadcasts | Email broadcasts, newest first, with delivery counts.
[**broadcastsSchedule**](BroadcastsAPI.md#broadcastsschedule) | **POST** /broadcasts/{broadcastId}/schedule | Send a broadcast now, or at a time. It goes to every subscribed address.
[**broadcastsTest**](BroadcastsAPI.md#broadcaststest) | **POST** /broadcasts/{broadcastId}/test | Email a broadcast to the creator’s own address only, marked as a test.
[**broadcastsUpdate**](BroadcastsAPI.md#broadcastsupdate) | **PATCH** /broadcasts/{broadcastId} | Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.


# **broadcastsCancel**
```swift
    open class func broadcastsCancel(broadcastId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Stop a broadcast that has not started going out.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastId = "broadcastId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Stop a broadcast that has not started going out.
BroadcastsAPI.broadcastsCancel(broadcastId: broadcastId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **broadcastId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **broadcastsCreate**
```swift
    open class func broadcastsCreate(broadcastsCreateRequest: BroadcastsCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastsCreateRequest = broadcasts_create_request(subject: "subject_example", bodyText: "bodyText_example") // BroadcastsCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.
BroadcastsAPI.broadcastsCreate(broadcastsCreateRequest: broadcastsCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **broadcastsCreateRequest** | [**BroadcastsCreateRequest**](BroadcastsCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **broadcastsGet**
```swift
    open class func broadcastsGet(broadcastId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One email broadcast with its message and delivery counts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastId = "broadcastId_example" // String | 

// One email broadcast with its message and delivery counts.
BroadcastsAPI.broadcastsGet(broadcastId: broadcastId) { (response, error) in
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
 **broadcastId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **broadcastsList**
```swift
    open class func broadcastsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Email broadcasts, newest first, with delivery counts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Email broadcasts, newest first, with delivery counts.
BroadcastsAPI.broadcastsList() { (response, error) in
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

# **broadcastsSchedule**
```swift
    open class func broadcastsSchedule(broadcastId: String, broadcastsScheduleRequest: BroadcastsScheduleRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send a broadcast now, or at a time. It goes to every subscribed address.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastId = "broadcastId_example" // String | 
let broadcastsScheduleRequest = broadcasts_schedule_request(scheduledFor: Date()) // BroadcastsScheduleRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send a broadcast now, or at a time. It goes to every subscribed address.
BroadcastsAPI.broadcastsSchedule(broadcastId: broadcastId, broadcastsScheduleRequest: broadcastsScheduleRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **broadcastId** | **String** |  | 
 **broadcastsScheduleRequest** | [**BroadcastsScheduleRequest**](BroadcastsScheduleRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **broadcastsTest**
```swift
    open class func broadcastsTest(broadcastId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Email a broadcast to the creator’s own address only, marked as a test.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastId = "broadcastId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Email a broadcast to the creator’s own address only, marked as a test.
BroadcastsAPI.broadcastsTest(broadcastId: broadcastId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **broadcastId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **broadcastsUpdate**
```swift
    open class func broadcastsUpdate(broadcastId: String, broadcastsUpdateRequest: BroadcastsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let broadcastId = "broadcastId_example" // String | 
let broadcastsUpdateRequest = broadcasts_update_request(subject: "subject_example", bodyText: "bodyText_example") // BroadcastsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.
BroadcastsAPI.broadcastsUpdate(broadcastId: broadcastId, broadcastsUpdateRequest: broadcastsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **broadcastId** | **String** |  | 
 **broadcastsUpdateRequest** | [**BroadcastsUpdateRequest**](BroadcastsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

