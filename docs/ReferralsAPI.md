# ReferralsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**referralsGet**](ReferralsAPI.md#referralsget) | **GET** /referrals | The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.


# **referralsGet**
```swift
    open class func referralsGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.
ReferralsAPI.referralsGet() { (response, error) in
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

