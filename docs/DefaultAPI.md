# DefaultAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**webhookEventRegistration**](DefaultAPI.md#webhookeventregistration) | **POST** /event.registration | Delivered by Atlas as &#x60;event.registration&#x60; to apps granted events:read.
[**webhookInventoryLow**](DefaultAPI.md#webhookinventorylow) | **POST** /inventory.low | Delivered by Atlas as &#x60;inventory.low&#x60; to apps granted products:read.
[**webhookLinkClicked**](DefaultAPI.md#webhooklinkclicked) | **POST** /link.clicked | Delivered by Atlas as &#x60;link.clicked&#x60; to apps granted analytics:read.
[**webhookOrderFulfilled**](DefaultAPI.md#webhookorderfulfilled) | **POST** /order.fulfilled | Delivered by Atlas as &#x60;order.fulfilled&#x60; to apps granted orders:read.
[**webhookOrderPaid**](DefaultAPI.md#webhookorderpaid) | **POST** /order.paid | Delivered by Atlas as &#x60;order.paid&#x60; to apps granted orders:read.
[**webhookOrderRefunded**](DefaultAPI.md#webhookorderrefunded) | **POST** /order.refunded | Delivered by Atlas as &#x60;order.refunded&#x60; to apps granted orders:read.
[**webhookProductUpdated**](DefaultAPI.md#webhookproductupdated) | **POST** /product.updated | Delivered by Atlas as &#x60;product.updated&#x60; to apps granted products:read.
[**webhookSubscriberCreated**](DefaultAPI.md#webhooksubscribercreated) | **POST** /subscriber.created | Delivered by Atlas as &#x60;subscriber.created&#x60; to apps granted audience:read.


# **webhookEventRegistration**
```swift
    open class func webhookEventRegistration(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `event.registration` to apps granted events:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `event.registration` to apps granted events:read.
DefaultAPI.webhookEventRegistration(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookInventoryLow**
```swift
    open class func webhookInventoryLow(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `inventory.low` to apps granted products:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `inventory.low` to apps granted products:read.
DefaultAPI.webhookInventoryLow(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookLinkClicked**
```swift
    open class func webhookLinkClicked(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `link.clicked` to apps granted analytics:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `link.clicked` to apps granted analytics:read.
DefaultAPI.webhookLinkClicked(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookOrderFulfilled**
```swift
    open class func webhookOrderFulfilled(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `order.fulfilled` to apps granted orders:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `order.fulfilled` to apps granted orders:read.
DefaultAPI.webhookOrderFulfilled(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookOrderPaid**
```swift
    open class func webhookOrderPaid(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `order.paid` to apps granted orders:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `order.paid` to apps granted orders:read.
DefaultAPI.webhookOrderPaid(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookOrderRefunded**
```swift
    open class func webhookOrderRefunded(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `order.refunded` to apps granted orders:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `order.refunded` to apps granted orders:read.
DefaultAPI.webhookOrderRefunded(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookProductUpdated**
```swift
    open class func webhookProductUpdated(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `product.updated` to apps granted products:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `product.updated` to apps granted products:read.
DefaultAPI.webhookProductUpdated(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhookSubscriberCreated**
```swift
    open class func webhookSubscriberCreated(webhookOrderPaidRequest: WebhookOrderPaidRequest? = nil, completion: @escaping (_ data: Void?, _ error: Error?) -> Void)
```

Delivered by Atlas as `subscriber.created` to apps granted audience:read.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let webhookOrderPaidRequest =  // WebhookOrderPaidRequest |  (optional)

// Delivered by Atlas as `subscriber.created` to apps granted audience:read.
DefaultAPI.webhookSubscriberCreated(webhookOrderPaidRequest: webhookOrderPaidRequest) { (response, error) in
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
 **webhookOrderPaidRequest** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

