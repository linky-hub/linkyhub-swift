# OrdersAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ordersFulfil**](OrdersAPI.md#ordersfulfil) | **POST** /orders/{orderId}/fulfil | Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.
[**ordersGet**](OrdersAPI.md#ordersget) | **GET** /orders/{orderId} | One order. Buyer details only with orders:read_customer.
[**ordersGrantDownloads**](OrdersAPI.md#ordersgrantdownloads) | **POST** /orders/{orderId}/grant-downloads | Give a buyer more downloads and a fresh 30-day window.
[**ordersList**](OrdersAPI.md#orderslist) | **GET** /orders | Sales, newest first. Buyer details only with orders:read_customer. Paginated.
[**ordersRefund**](OrdersAPI.md#ordersrefund) | **POST** /orders/{orderId}/refunds | Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.
[**ordersRefunds**](OrdersAPI.md#ordersrefunds) | **GET** /orders/{orderId}/refunds | Refunds issued against an order.
[**ordersResendReceipt**](OrdersAPI.md#ordersresendreceipt) | **POST** /orders/{orderId}/resend-receipt | Email the buyer their receipt again.


# **ordersFulfil**
```swift
    open class func ordersFulfil(orderId: String, ordersFulfilRequest: OrdersFulfilRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 
let ordersFulfilRequest = orders_fulfil_request(trackingNumber: "trackingNumber_example", carrier: "carrier_example", trackingUrl: "trackingUrl_example", notifyBuyer: false) // OrdersFulfilRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.
OrdersAPI.ordersFulfil(orderId: orderId, ordersFulfilRequest: ordersFulfilRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **orderId** | **String** |  | 
 **ordersFulfilRequest** | [**OrdersFulfilRequest**](OrdersFulfilRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersGet**
```swift
    open class func ordersGet(orderId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One order. Buyer details only with orders:read_customer.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 

// One order. Buyer details only with orders:read_customer.
OrdersAPI.ordersGet(orderId: orderId) { (response, error) in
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
 **orderId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersGrantDownloads**
```swift
    open class func ordersGrantDownloads(orderId: String, ordersGrantDownloadsRequest: OrdersGrantDownloadsRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Give a buyer more downloads and a fresh 30-day window.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 
let ordersGrantDownloadsRequest = orders_grantDownloads_request(extra: 123) // OrdersGrantDownloadsRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Give a buyer more downloads and a fresh 30-day window.
OrdersAPI.ordersGrantDownloads(orderId: orderId, ordersGrantDownloadsRequest: ordersGrantDownloadsRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **orderId** | **String** |  | 
 **ordersGrantDownloadsRequest** | [**OrdersGrantDownloadsRequest**](OrdersGrantDownloadsRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersList**
```swift
    open class func ordersList(status: Status_ordersList? = nil, productId: String? = nil, since: Date? = nil, updatedSince: Date? = nil, limit: Int? = nil, cursor: String? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Sales, newest first. Buyer details only with orders:read_customer. Paginated.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let status = "status_example" // String |  (optional)
let productId = "productId_example" // String |  (optional)
let since = Date() // Date |  (optional)
let updatedSince = Date() // Date |  (optional)
let limit = 987 // Int |  (optional)
let cursor = "cursor_example" // String |  (optional)

// Sales, newest first. Buyer details only with orders:read_customer. Paginated.
OrdersAPI.ordersList(status: status, productId: productId, since: since, updatedSince: updatedSince, limit: limit, cursor: cursor) { (response, error) in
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
 **status** | **String** |  | [optional] 
 **productId** | **String** |  | [optional] 
 **since** | **Date** |  | [optional] 
 **updatedSince** | **Date** |  | [optional] 
 **limit** | **Int** |  | [optional] 
 **cursor** | **String** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersRefund**
```swift
    open class func ordersRefund(orderId: String, idempotencyKey: String, ordersRefundRequest: OrdersRefundRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | 
let ordersRefundRequest = orders_refund_request(amountCents: 123, reason: "reason_example") // OrdersRefundRequest | 

// Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.
OrdersAPI.ordersRefund(orderId: orderId, idempotencyKey: idempotencyKey, ordersRefundRequest: ordersRefundRequest) { (response, error) in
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
 **orderId** | **String** |  | 
 **idempotencyKey** | **String** |  | 
 **ordersRefundRequest** | [**OrdersRefundRequest**](OrdersRefundRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersRefunds**
```swift
    open class func ordersRefunds(orderId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Refunds issued against an order.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 

// Refunds issued against an order.
OrdersAPI.ordersRefunds(orderId: orderId) { (response, error) in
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
 **orderId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **ordersResendReceipt**
```swift
    open class func ordersResendReceipt(orderId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Email the buyer their receipt again.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Email the buyer their receipt again.
OrdersAPI.ordersResendReceipt(orderId: orderId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **orderId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

