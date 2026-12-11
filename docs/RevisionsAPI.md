# RevisionsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**revisionsDiff**](RevisionsAPI.md#revisionsdiff) | **GET** /pages/{pageId}/revisions/{revisionId}/diff | What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.
[**revisionsGet**](RevisionsAPI.md#revisionsget) | **GET** /pages/{pageId}/revisions/{revisionId} | One revision: its theme and blocks.
[**revisionsList**](RevisionsAPI.md#revisionslist) | **GET** /pages/{pageId}/revisions | Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.
[**revisionsRestore**](RevisionsAPI.md#revisionsrestore) | **POST** /pages/{pageId}/revisions/{revisionId}/restore | Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.


# **revisionsDiff**
```swift
    open class func revisionsDiff(pageId: String, revisionId: String, against: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let revisionId = "revisionId_example" // String | 
let against = "against_example" // String |  (optional)

// What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.
RevisionsAPI.revisionsDiff(pageId: pageId, revisionId: revisionId, against: against) { (response, error) in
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
 **pageId** | **String** |  | 
 **revisionId** | **String** |  | 
 **against** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revisionsGet**
```swift
    open class func revisionsGet(pageId: String, revisionId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One revision: its theme and blocks.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let revisionId = "revisionId_example" // String | 

// One revision: its theme and blocks.
RevisionsAPI.revisionsGet(pageId: pageId, revisionId: revisionId) { (response, error) in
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
 **pageId** | **String** |  | 
 **revisionId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revisionsList**
```swift
    open class func revisionsList(pageId: String, limit: Int? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let limit = 987 // Int |  (optional)

// Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.
RevisionsAPI.revisionsList(pageId: pageId, limit: limit) { (response, error) in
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
 **pageId** | **String** |  | 
 **limit** | **Int** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revisionsRestore**
```swift
    open class func revisionsRestore(pageId: String, revisionId: String, revisionsRestoreRequest: RevisionsRestoreRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let revisionId = "revisionId_example" // String | 
let revisionsRestoreRequest = revisions_restore_request(toDraft: false) // RevisionsRestoreRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.
RevisionsAPI.revisionsRestore(pageId: pageId, revisionId: revisionId, revisionsRestoreRequest: revisionsRestoreRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **revisionId** | **String** |  | 
 **revisionsRestoreRequest** | [**RevisionsRestoreRequest**](RevisionsRestoreRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

