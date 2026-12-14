# MediaAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mediaFonts**](MediaAPI.md#mediafonts) | **POST** /media/fonts | Upload a custom font (Pro; multipart part \&quot;file\&quot;; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.
[**mediaUpload**](MediaAPI.md#mediaupload) | **POST** /media | Upload an image or SVG icon (multipart, part \&quot;file\&quot;; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.
[**mediaVideos**](MediaAPI.md#mediavideos) | **POST** /media/videos | Upload a video (Pro) for a video background or block: multipart part \&quot;file\&quot;, or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side &#x60;width&#x60;, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.


# **mediaFonts**
```swift
    open class func mediaFonts(file: String, idempotencyKey: String? = nil, family: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Upload a custom font (Pro; multipart part \"file\"; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let file = "file_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)
let family = "family_example" // String | Echoed back, for customFonts. (optional)

// Upload a custom font (Pro; multipart part \"file\"; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.
MediaAPI.mediaFonts(file: file, idempotencyKey: idempotencyKey, family: family) { (response, error) in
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
 **file** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 
 **family** | **String** | Echoed back, for customFonts. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUpload**
```swift
    open class func mediaUpload(file: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Upload an image or SVG icon (multipart, part \"file\"; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let file = "file_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Upload an image or SVG icon (multipart, part \"file\"; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.
MediaAPI.mediaUpload(file: file, idempotencyKey: idempotencyKey) { (response, error) in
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
 **file** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaVideos**
```swift
    open class func mediaVideos(file: String, idempotencyKey: String? = nil, width: Int? = nil, start: Double? = nil, duration: Double? = nil, mute: Bool? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Upload a video (Pro) for a video background or block: multipart part \"file\", or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side `width`, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let file = "file_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)
let width = 987 // Int | Longest side of the output in px (default 720). (optional)
let start = 987 // Double | Seconds to skip from the start. (optional)
let duration = 987 // Double | Seconds to keep (max 120). (optional)
let mute = true // Bool | Drop the audio track. (optional)

// Upload a video (Pro) for a video background or block: multipart part \"file\", or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side `width`, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.
MediaAPI.mediaVideos(file: file, idempotencyKey: idempotencyKey, width: width, start: start, duration: duration, mute: mute) { (response, error) in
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
 **file** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 
 **width** | **Int** | Longest side of the output in px (default 720). | [optional] 
 **start** | **Double** | Seconds to skip from the start. | [optional] 
 **duration** | **Double** | Seconds to keep (max 120). | [optional] 
 **mute** | **Bool** | Drop the audio track. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

