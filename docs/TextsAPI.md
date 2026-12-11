# TextsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**textsCreate**](TextsAPI.md#textscreate) | **POST** /texts | Draft a text broadcast to the text list.
[**textsDelete**](TextsAPI.md#textsdelete) | **DELETE** /texts/{textId} | Delete a text broadcast that has not been sent. Sent ones stay as a record.
[**textsList**](TextsAPI.md#textslist) | **GET** /texts | Text broadcasts, newest first (up to 50), with segments and delivery counts.
[**textsMeasure**](TextsAPI.md#textsmeasure) | **POST** /texts/measure | How many SMS segments a message takes, before anything is saved.
[**textsSend**](TextsAPI.md#textssend) | **POST** /texts/{textId}/send | Send a drafted text broadcast through Hermetica.
[**textsSubscribersCreate**](TextsAPI.md#textssubscriberscreate) | **POST** /texts/subscribers | Add a phone number to the text list, recording the consent wording the person agreed to.
[**textsSubscribersList**](TextsAPI.md#textssubscriberslist) | **GET** /texts/subscribers | The text list, newest first (up to 500), with when and how each person consented.
[**textsSubscribersOptOut**](TextsAPI.md#textssubscribersoptout) | **POST** /texts/subscribers/opt-out | Stop texting a number. Idempotent; the consent record is kept.


# **textsCreate**
```swift
    open class func textsCreate(textsCreateRequest: TextsCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Draft a text broadcast to the text list.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textsCreateRequest = texts_create_request(body: "body_example") // TextsCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Draft a text broadcast to the text list.
TextsAPI.textsCreate(textsCreateRequest: textsCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textsCreateRequest** | [**TextsCreateRequest**](TextsCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **textsDelete**
```swift
    open class func textsDelete(textId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a text broadcast that has not been sent. Sent ones stay as a record.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textId = "textId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete a text broadcast that has not been sent. Sent ones stay as a record.
TextsAPI.textsDelete(textId: textId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **textsList**
```swift
    open class func textsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Text broadcasts, newest first (up to 50), with segments and delivery counts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Text broadcasts, newest first (up to 50), with segments and delivery counts.
TextsAPI.textsList() { (response, error) in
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

# **textsMeasure**
```swift
    open class func textsMeasure(textsMeasureRequest: TextsMeasureRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

How many SMS segments a message takes, before anything is saved.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textsMeasureRequest = texts_measure_request(body: "body_example") // TextsMeasureRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// How many SMS segments a message takes, before anything is saved.
TextsAPI.textsMeasure(textsMeasureRequest: textsMeasureRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textsMeasureRequest** | [**TextsMeasureRequest**](TextsMeasureRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **textsSend**
```swift
    open class func textsSend(textId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send a drafted text broadcast through Hermetica.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textId = "textId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send a drafted text broadcast through Hermetica.
TextsAPI.textsSend(textId: textId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **textsSubscribersCreate**
```swift
    open class func textsSubscribersCreate(textsSubscribersCreateRequest: TextsSubscribersCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Add a phone number to the text list, recording the consent wording the person agreed to.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textsSubscribersCreateRequest = texts_subscribers_create_request(phone: "phone_example", consentText: "consentText_example") // TextsSubscribersCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Add a phone number to the text list, recording the consent wording the person agreed to.
TextsAPI.textsSubscribersCreate(textsSubscribersCreateRequest: textsSubscribersCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textsSubscribersCreateRequest** | [**TextsSubscribersCreateRequest**](TextsSubscribersCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **textsSubscribersList**
```swift
    open class func textsSubscribersList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

The text list, newest first (up to 500), with when and how each person consented.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The text list, newest first (up to 500), with when and how each person consented.
TextsAPI.textsSubscribersList() { (response, error) in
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

# **textsSubscribersOptOut**
```swift
    open class func textsSubscribersOptOut(textsSubscribersOptOutRequest: TextsSubscribersOptOutRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Stop texting a number. Idempotent; the consent record is kept.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let textsSubscribersOptOutRequest = texts_subscribers_optOut_request(phone: "phone_example") // TextsSubscribersOptOutRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Stop texting a number. Idempotent; the consent record is kept.
TextsAPI.textsSubscribersOptOut(textsSubscribersOptOutRequest: textsSubscribersOptOutRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **textsSubscribersOptOutRequest** | [**TextsSubscribersOptOutRequest**](TextsSubscribersOptOutRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

