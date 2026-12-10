# ShopifyAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**shopifyDisconnect**](ShopifyAPI.md#shopifydisconnect) | **DELETE** /shopify | Disconnect Shopify and delete the products it created.
[**shopifyGet**](ShopifyAPI.md#shopifyget) | **GET** /shopify | The connected Shopify store, if any, and how its last sync went. Never the token.
[**shopifySync**](ShopifyAPI.md#shopifysync) | **POST** /shopify/sync | Pull the Shopify store’s products in, updating ones already synced.


# **shopifyDisconnect**
```swift
    open class func shopifyDisconnect(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Disconnect Shopify and delete the products it created.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Disconnect Shopify and delete the products it created.
ShopifyAPI.shopifyDisconnect() { (response, error) in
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

# **shopifyGet**
```swift
    open class func shopifyGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The connected Shopify store, if any, and how its last sync went. Never the token.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The connected Shopify store, if any, and how its last sync went. Never the token.
ShopifyAPI.shopifyGet() { (response, error) in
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

# **shopifySync**
```swift
    open class func shopifySync(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Pull the Shopify store’s products in, updating ones already synced.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Pull the Shopify store’s products in, updating ones already synced.
ShopifyAPI.shopifySync() { (response, error) in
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

