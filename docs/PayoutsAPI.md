# PayoutsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**payoutsGet**](PayoutsAPI.md#payoutsget) | **GET** /payouts | Whether the creator can take payments, and through what. Read only, always.
[**payoutsPaypalDisconnect**](PayoutsAPI.md#payoutspaypaldisconnect) | **DELETE** /payouts/paypal | Stop taking PayPal payments. Personal API keys only.
[**payoutsPaypalOnboarding**](PayoutsAPI.md#payoutspaypalonboarding) | **POST** /payouts/paypal/onboarding | A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.
[**payoutsRefresh**](PayoutsAPI.md#payoutsrefresh) | **POST** /payouts/refresh | Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
[**payoutsStripeDashboard**](PayoutsAPI.md#payoutsstripedashboard) | **POST** /payouts/stripe/dashboard-link | A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.
[**payoutsStripeOnboarding**](PayoutsAPI.md#payoutsstripeonboarding) | **POST** /payouts/stripe/onboarding | A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.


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

# **payoutsPaypalDisconnect**
```swift
    open class func payoutsPaypalDisconnect(idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Stop taking PayPal payments. Personal API keys only.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Stop taking PayPal payments. Personal API keys only.
PayoutsAPI.payoutsPaypalDisconnect(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payoutsPaypalOnboarding**
```swift
    open class func payoutsPaypalOnboarding(idempotencyKey: String? = nil, completion: @escaping (_ data: PayoutsStripeOnboarding200Response?, _ error: Error?) -> Void)
```

A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.
PayoutsAPI.payoutsPaypalOnboarding(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payoutsRefresh**
```swift
    open class func payoutsRefresh(idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
PayoutsAPI.payoutsRefresh(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payoutsStripeDashboard**
```swift
    open class func payoutsStripeDashboard(idempotencyKey: String? = nil, completion: @escaping (_ data: PayoutsStripeOnboarding200Response?, _ error: Error?) -> Void)
```

A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.
PayoutsAPI.payoutsStripeDashboard(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **payoutsStripeOnboarding**
```swift
    open class func payoutsStripeOnboarding(idempotencyKey: String? = nil, completion: @escaping (_ data: PayoutsStripeOnboarding200Response?, _ error: Error?) -> Void)
```

A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.
PayoutsAPI.payoutsStripeOnboarding(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

