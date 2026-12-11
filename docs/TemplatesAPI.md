# TemplatesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**templatesList**](TemplatesAPI.md#templateslist) | **GET** /templates | Templates that can be applied to a page, with a preview of each and whether the plan allows it.
[**templatesSubmissions**](TemplatesAPI.md#templatessubmissions) | **GET** /templates/submissions | Templates the creator has submitted to the gallery, and where each is in review.
[**templatesSubmit**](TemplatesAPI.md#templatessubmit) | **POST** /templates/submissions | Submit the page’s layout and look to the template gallery. Links and text are stripped first.
[**templatesWithdraw**](TemplatesAPI.md#templateswithdraw) | **DELETE** /templates/submissions/{templateId} | Withdraw a submission that is still waiting for review.


# **templatesList**
```swift
    open class func templatesList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Templates that can be applied to a page, with a preview of each and whether the plan allows it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Templates that can be applied to a page, with a preview of each and whether the plan allows it.
TemplatesAPI.templatesList() { (response, error) in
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

# **templatesSubmissions**
```swift
    open class func templatesSubmissions(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Templates the creator has submitted to the gallery, and where each is in review.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Templates the creator has submitted to the gallery, and where each is in review.
TemplatesAPI.templatesSubmissions() { (response, error) in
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

# **templatesSubmit**
```swift
    open class func templatesSubmit(templatesSubmitRequest: TemplatesSubmitRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Submit the page’s layout and look to the template gallery. Links and text are stripped first.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let templatesSubmitRequest = templates_submit_request(name: "name_example", description: "description_example", category: "category_example") // TemplatesSubmitRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Submit the page’s layout and look to the template gallery. Links and text are stripped first.
TemplatesAPI.templatesSubmit(templatesSubmitRequest: templatesSubmitRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **templatesSubmitRequest** | [**TemplatesSubmitRequest**](TemplatesSubmitRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **templatesWithdraw**
```swift
    open class func templatesWithdraw(templateId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Withdraw a submission that is still waiting for review.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let templateId = "templateId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Withdraw a submission that is still waiting for review.
TemplatesAPI.templatesWithdraw(templateId: templateId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **templateId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

