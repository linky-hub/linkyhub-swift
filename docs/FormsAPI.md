# FormsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**formsList**](FormsAPI.md#formslist) | **GET** /forms | FORM blocks on the creator’s pages, each with its number of saved answers.
[**formsSubmissionsDelete**](FormsAPI.md#formssubmissionsdelete) | **DELETE** /form-submissions/{submissionId} | Delete one saved form answer.
[**formsSubmissionsList**](FormsAPI.md#formssubmissionslist) | **GET** /forms/{blockId}/submissions | Answers saved by a FORM block, newest first. data holds each answer keyed by field label.


# **formsList**
```swift
    open class func formsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

FORM blocks on the creator’s pages, each with its number of saved answers.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// FORM blocks on the creator’s pages, each with its number of saved answers.
FormsAPI.formsList() { (response, error) in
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

# **formsSubmissionsDelete**
```swift
    open class func formsSubmissionsDelete(submissionId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete one saved form answer.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let submissionId = "submissionId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete one saved form answer.
FormsAPI.formsSubmissionsDelete(submissionId: submissionId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **submissionId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **formsSubmissionsList**
```swift
    open class func formsSubmissionsList(blockId: String, limit: Int? = nil, cursor: String? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Answers saved by a FORM block, newest first. data holds each answer keyed by field label.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let limit = 987 // Int |  (optional)
let cursor = "cursor_example" // String |  (optional)

// Answers saved by a FORM block, newest first. data holds each answer keyed by field label.
FormsAPI.formsSubmissionsList(blockId: blockId, limit: limit, cursor: cursor) { (response, error) in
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
 **blockId** | **String** |  | 
 **limit** | **Int** |  | [optional] 
 **cursor** | **String** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

