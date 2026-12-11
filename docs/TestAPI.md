# TestAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**testOrdersCreate**](TestAPI.md#testorderscreate) | **POST** /test/orders | Test mode: create a PAID order flagged test:true on the creator’s product and fire order.paid. Only for an app in development acting for its owner, or a personal API key. No money moves, the buyer is never emailed, and test orders are left out of earnings, analytics, payouts and salesCount.
[**testOrdersRefund**](TestAPI.md#testordersrefund) | **POST** /test/orders/{orderId}/refunds | Refund a test order in full or in part. Nothing goes through Stripe; the order is marked refunded and order.refunded fires. Idempotency-Key is optional here. Real orders use POST /orders/{orderId}/refunds.


# **testOrdersCreate**
```swift
    open class func testOrdersCreate(testOrdersCreateRequest: TestOrdersCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Test mode: create a PAID order flagged test:true on the creator’s product and fire order.paid. Only for an app in development acting for its owner, or a personal API key. No money moves, the buyer is never emailed, and test orders are left out of earnings, analytics, payouts and salesCount.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let testOrdersCreateRequest = test_orders_create_request(productId: "productId_example", variantId: "variantId_example", buyer: test_orders_create_request_buyer(email: "email_example", name: "name_example", shippingAddress: test_orders_create_request_buyer_shippingAddress(name: "name_example", line1: "line1_example", line2: "line2_example", city: "city_example", state: "state_example", postalCode: "postalCode_example", country: "country_example", phone: "phone_example"))) // TestOrdersCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Test mode: create a PAID order flagged test:true on the creator’s product and fire order.paid. Only for an app in development acting for its owner, or a personal API key. No money moves, the buyer is never emailed, and test orders are left out of earnings, analytics, payouts and salesCount.
TestAPI.testOrdersCreate(testOrdersCreateRequest: testOrdersCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **testOrdersCreateRequest** | [**TestOrdersCreateRequest**](TestOrdersCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **testOrdersRefund**
```swift
    open class func testOrdersRefund(orderId: String, ordersRefundRequest: OrdersRefundRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Refund a test order in full or in part. Nothing goes through Stripe; the order is marked refunded and order.refunded fires. Idempotency-Key is optional here. Real orders use POST /orders/{orderId}/refunds.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let orderId = "orderId_example" // String | 
let ordersRefundRequest = orders_refund_request(amountCents: 123, reason: "reason_example") // OrdersRefundRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Refund a test order in full or in part. Nothing goes through Stripe; the order is marked refunded and order.refunded fires. Idempotency-Key is optional here. Real orders use POST /orders/{orderId}/refunds.
TestAPI.testOrdersRefund(orderId: orderId, ordersRefundRequest: ordersRefundRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **ordersRefundRequest** | [**OrdersRefundRequest**](OrdersRefundRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

