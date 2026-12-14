# QrAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**qrGet**](QrAPI.md#qrget) | **GET** /qr | An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.


# **qrGet**
```swift
    open class func qrGet(foreground: String? = nil, background: String? = nil, size: Int? = nil, logo: Bool? = nil, margin: Int? = nil, track: Bool? = nil, utmMedium: String? = nil, shortLinkId: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let foreground = "foreground_example" // String |  (optional)
let background = "background_example" // String |  (optional)
let size = 987 // Int |  (optional)
let logo = true // Bool |  (optional)
let margin = 987 // Int |  (optional)
let track = true // Bool |  (optional)
let utmMedium = "utmMedium_example" // String |  (optional)
let shortLinkId = "shortLinkId_example" // String |  (optional)

// An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.
QrAPI.qrGet(foreground: foreground, background: background, size: size, logo: logo, margin: margin, track: track, utmMedium: utmMedium, shortLinkId: shortLinkId) { (response, error) in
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
 **foreground** | **String** |  | [optional] 
 **background** | **String** |  | [optional] 
 **size** | **Int** |  | [optional] 
 **logo** | **Bool** |  | [optional] 
 **margin** | **Int** |  | [optional] 
 **track** | **Bool** |  | [optional] 
 **utmMedium** | **String** |  | [optional] 
 **shortLinkId** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

