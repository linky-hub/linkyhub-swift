# PayoutsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**payoutsGet**](PayoutsAPI.md#payoutsget) | **GET** /payouts | Whether the creator can take payments, and through what. Read only, always.
[**payoutsRefresh**](PayoutsAPI.md#payoutsrefresh) | **POST** /payouts/refresh | Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.


# **payoutsGet**
```swift
    open class func payoutsGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Whether the creator can take payments, and through what. Read only, always.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Whether the creator can take payments, and through what. Read only, always.
PayoutsAPI.payoutsGet() { (response, error) in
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

# **payoutsRefresh**
```swift
    open class func payoutsRefresh(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
PayoutsAPI.payoutsRefresh() { (response, error) in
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

