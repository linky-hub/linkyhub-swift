# BookingsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bookingsAvailabilityGet**](BookingsAPI.md#bookingsavailabilityget) | **GET** /bookings/availability | The weekly windows booking blocks draw their slots from.
[**bookingsAvailabilitySet**](BookingsAPI.md#bookingsavailabilityset) | **PUT** /bookings/availability | Replace the weekly availability. Minutes count from midnight in each rule’s time zone.
[**bookingsList**](BookingsAPI.md#bookingslist) | **GET** /bookings | Upcoming and past bookings. Attendee details only with orders:read_customer.


# **bookingsAvailabilityGet**
```swift
    open class func bookingsAvailabilityGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The weekly windows booking blocks draw their slots from.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The weekly windows booking blocks draw their slots from.
BookingsAPI.bookingsAvailabilityGet() { (response, error) in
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

# **bookingsAvailabilitySet**
```swift
    open class func bookingsAvailabilitySet(bookingsAvailabilitySetRequest: BookingsAvailabilitySetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace the weekly availability. Minutes count from midnight in each rule’s time zone.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let bookingsAvailabilitySetRequest = bookings_availability_set_request(rules: [bookings_availability_set_request_rules_inner(dayOfWeek: 123, startMinute: 123, endMinute: 123, slotMinutes: 123, bufferMinutes: 123, timezone: "timezone_example")]) // BookingsAvailabilitySetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace the weekly availability. Minutes count from midnight in each rule’s time zone.
BookingsAPI.bookingsAvailabilitySet(bookingsAvailabilitySetRequest: bookingsAvailabilitySetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **bookingsAvailabilitySetRequest** | [**BookingsAvailabilitySetRequest**](BookingsAvailabilitySetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bookingsList**
```swift
    open class func bookingsList(since: Date? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Upcoming and past bookings. Attendee details only with orders:read_customer.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let since = Date() // Date |  (optional)

// Upcoming and past bookings. Attendee details only with orders:read_customer.
BookingsAPI.bookingsList(since: since) { (response, error) in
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
 **since** | **Date** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

