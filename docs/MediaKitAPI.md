# MediaKitAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mediaKitGet**](MediaKitAPI.md#mediakitget) | **GET** /media-kit | The media kit: its copy, which numbers it shows, whether it is published, and its private link.
[**mediaKitRotateLink**](MediaKitAPI.md#mediakitrotatelink) | **POST** /media-kit/rotate-link | Give the media kit a new private link. Links already sent stop working.
[**mediaKitUpdate**](MediaKitAPI.md#mediakitupdate) | **PUT** /media-kit | Replace the media kit’s copy and switches. Publishing it needs a paid plan.


# **mediaKitGet**
```swift
    open class func mediaKitGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The media kit: its copy, which numbers it shows, whether it is published, and its private link.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The media kit: its copy, which numbers it shows, whether it is published, and its private link.
MediaKitAPI.mediaKitGet() { (response, error) in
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

# **mediaKitRotateLink**
```swift
    open class func mediaKitRotateLink(idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Give the media kit a new private link. Links already sent stop working.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Give the media kit a new private link. Links already sent stop working.
MediaKitAPI.mediaKitRotateLink(idempotencyKey: idempotencyKey) { (response, error) in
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

# **mediaKitUpdate**
```swift
    open class func mediaKitUpdate(mediaKitUpdateRequest: MediaKitUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace the media kit’s copy and switches. Publishing it needs a paid plan.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let mediaKitUpdateRequest = mediaKit_update_request(headline: "headline_example", bio: "bio_example", audienceNote: "audienceNote_example", rateCard: "rateCard_example", contactEmail: "contactEmail_example", showViews: false, showClicks: false, showCountries: false, showDevices: false, showTopLinks: false, showSubscriberCount: false, isPublished: false) // MediaKitUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace the media kit’s copy and switches. Publishing it needs a paid plan.
MediaKitAPI.mediaKitUpdate(mediaKitUpdateRequest: mediaKitUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **mediaKitUpdateRequest** | [**MediaKitUpdateRequest**](MediaKitUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

