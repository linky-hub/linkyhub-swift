# HomeAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**homeGet**](HomeAPI.md#homeget) | **GET** /home | The dashboard home: page status, block and link counts, and the setup checklist.


# **homeGet**
```swift
    open class func homeGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The dashboard home: page status, block and link counts, and the setup checklist.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The dashboard home: page status, block and link counts, and the setup checklist.
HomeAPI.homeGet() { (response, error) in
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

