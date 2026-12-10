# PrintOnDemandAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**printOnDemandDisconnect**](PrintOnDemandAPI.md#printondemanddisconnect) | **DELETE** /print-on-demand | Disconnect the print provider and delete the products it created.
[**printOnDemandGet**](PrintOnDemandAPI.md#printondemandget) | **GET** /print-on-demand | The connected print provider, if any, and how its last sync went. Never the API key.
[**printOnDemandSync**](PrintOnDemandAPI.md#printondemandsync) | **POST** /print-on-demand/sync | Pull the print provider’s catalogue into products, updating ones already synced.


# **printOnDemandDisconnect**
```swift
    open class func printOnDemandDisconnect(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Disconnect the print provider and delete the products it created.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Disconnect the print provider and delete the products it created.
PrintOnDemandAPI.printOnDemandDisconnect() { (response, error) in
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

# **printOnDemandGet**
```swift
    open class func printOnDemandGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The connected print provider, if any, and how its last sync went. Never the API key.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The connected print provider, if any, and how its last sync went. Never the API key.
PrintOnDemandAPI.printOnDemandGet() { (response, error) in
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

# **printOnDemandSync**
```swift
    open class func printOnDemandSync(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Pull the print provider’s catalogue into products, updating ones already synced.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Pull the print provider’s catalogue into products, updating ones already synced.
PrintOnDemandAPI.printOnDemandSync() { (response, error) in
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

