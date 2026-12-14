# LinksAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**linksCreate**](LinksAPI.md#linkscreate) | **POST** /links | Create a short link to a public URL. The slug is generated unless given.
[**linksDelete**](LinksAPI.md#linksdelete) | **DELETE** /links/{linkId} | Delete a short link. Anyone following it afterwards gets a 404.
[**linksList**](LinksAPI.md#linkslist) | **GET** /links | Short links with click counts, and how many the plan allows.
[**linksOptions**](LinksAPI.md#linksoptions) | **PATCH** /links/{linkId}/options | Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).
[**linksStats**](LinksAPI.md#linksstats) | **GET** /links/{linkId}/stats | A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.
[**linksUpdate**](LinksAPI.md#linksupdate) | **PATCH** /links/{linkId} | Change where a short link points, its title, or switch it off.


# **linksCreate**
```swift
    open class func linksCreate(linksCreateRequest: LinksCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Create a short link to a public URL. The slug is generated unless given.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linksCreateRequest = links_create_request(destination: "destination_example", slug: "slug_example", title: "title_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmTerm: "utmTerm_example", utmContent: "utmContent_example", expiresAt: Date()) // LinksCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Create a short link to a public URL. The slug is generated unless given.
LinksAPI.linksCreate(linksCreateRequest: linksCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **linksCreateRequest** | [**LinksCreateRequest**](LinksCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksDelete**
```swift
    open class func linksDelete(linkId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a short link. Anyone following it afterwards gets a 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linkId = "linkId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete a short link. Anyone following it afterwards gets a 404.
LinksAPI.linksDelete(linkId: linkId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **linkId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksList**
```swift
    open class func linksList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Short links with click counts, and how many the plan allows.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Short links with click counts, and how many the plan allows.
LinksAPI.linksList() { (response, error) in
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

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksOptions**
```swift
    open class func linksOptions(linkId: String, linksOptionsRequest: LinksOptionsRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linkId = "linkId_example" // String | 
let linksOptionsRequest = links_options_request(expiredUrl: "expiredUrl_example", rules: links_options_request_rules(iosUrl: "iosUrl_example", androidUrl: "androidUrl_example", desktopUrl: "desktopUrl_example", geoUrls: [links_options_request_rules_geoUrls_inner(country: "country_example", url: "url_example")], appOpen: "appOpen_example", appOpenLabel: "appOpenLabel_example", appWebLabel: "appWebLabel_example"), password: "password_example") // LinksOptionsRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).
LinksAPI.linksOptions(linkId: linkId, linksOptionsRequest: linksOptionsRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **linkId** | **String** |  | 
 **linksOptionsRequest** | [**LinksOptionsRequest**](LinksOptionsRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksStats**
```swift
    open class func linksStats(linkId: String, range: ModelRange_linksStats? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linkId = "linkId_example" // String | 
let range = "range_example" // String |  (optional)

// A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.
LinksAPI.linksStats(linkId: linkId, range: range) { (response, error) in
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
 **linkId** | **String** |  | 
 **range** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksUpdate**
```swift
    open class func linksUpdate(linkId: String, linksUpdateRequest: LinksUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change where a short link points, its title, or switch it off.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linkId = "linkId_example" // String | 
let linksUpdateRequest = links_update_request(destination: "destination_example", title: "title_example", isActive: false) // LinksUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change where a short link points, its title, or switch it off.
LinksAPI.linksUpdate(linkId: linkId, linksUpdateRequest: linksUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **linkId** | **String** |  | 
 **linksUpdateRequest** | [**LinksUpdateRequest**](LinksUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

