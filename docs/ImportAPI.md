# ImportAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**importApply**](ImportAPI.md#importapply) | **POST** /import | Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
[**importPreview**](ImportAPI.md#importpreview) | **POST** /import/preview | Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.


# **importApply**
```swift
    open class func importApply(importApplyRequest: ImportApplyRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let importApplyRequest = import_apply_request(links: [import_apply_request_links_inner(title: "title_example", url: "url_example")], replaceExisting: false, includeSocials: false, socials: [import_apply_request_socials_inner(platform: "platform_example", url: "url_example")], includeTheme: false, theme: import_apply_request_theme(backgroundColor: "backgroundColor_example", accentColor: "accentColor_example", textColor: "textColor_example"), hideImportedLinks: false) // ImportApplyRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
ImportAPI.importApply(importApplyRequest: importApplyRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **importApplyRequest** | [**ImportApplyRequest**](ImportApplyRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **importPreview**
```swift
    open class func importPreview(importPreviewRequest: ImportPreviewRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let importPreviewRequest = import_preview_request(url: "url_example") // ImportPreviewRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.
ImportAPI.importPreview(importPreviewRequest: importPreviewRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **importPreviewRequest** | [**ImportPreviewRequest**](ImportPreviewRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

