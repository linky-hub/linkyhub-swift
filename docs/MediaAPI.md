# MediaAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mediaUpload**](MediaAPI.md#mediaupload) | **POST** /media | Upload an image (multipart, part \&quot;file\&quot;) and get a URL for product images or block settings.


# **mediaUpload**
```swift
    open class func mediaUpload(file: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Upload an image (multipart, part \"file\") and get a URL for product images or block settings.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let file = "file_example" // String | 

// Upload an image (multipart, part \"file\") and get a URL for product images or block settings.
MediaAPI.mediaUpload(file: file) { (response, error) in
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
 **file** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

