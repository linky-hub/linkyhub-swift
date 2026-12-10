# PagesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**pagesApplyTemplate**](PagesAPI.md#pagesapplytemplate) | **POST** /pages/{pageId}/template | Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
[**pagesList**](PagesAPI.md#pageslist) | **GET** /pages | The creator’s pages and the blocks on each, in display order.
[**pagesLock**](PagesAPI.md#pageslock) | **PUT** /pages/{pageId}/lock | Password-protect a page. Omit password to change only the hint; null removes the lock.
[**pagesMain**](PagesAPI.md#pagesmain) | **GET** /page | The main page in editing order, with its blocks and links.
[**pagesPublish**](PagesAPI.md#pagespublish) | **POST** /pages/{pageId}/publish | Put a page on the public internet.
[**pagesSettings**](PagesAPI.md#pagessettings) | **GET** /pages/{pageId}/settings | A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
[**pagesTheme**](PagesAPI.md#pagestheme) | **PUT** /pages/{pageId}/theme | Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
[**pagesUnpublish**](PagesAPI.md#pagesunpublish) | **POST** /pages/{pageId}/unpublish | Take a page offline.
[**pagesUpdate**](PagesAPI.md#pagesupdate) | **PATCH** /pages/{pageId} | Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).


# **pagesApplyTemplate**
```swift
    open class func pagesApplyTemplate(pageId: String, pagesApplyTemplateRequest: PagesApplyTemplateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesApplyTemplateRequest = pages_applyTemplate_request(templateId: "templateId_example") // PagesApplyTemplateRequest | 

// Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
PagesAPI.pagesApplyTemplate(pageId: pageId, pagesApplyTemplateRequest: pagesApplyTemplateRequest) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesApplyTemplateRequest** | [**PagesApplyTemplateRequest**](PagesApplyTemplateRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesList**
```swift
    open class func pagesList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

The creator’s pages and the blocks on each, in display order.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The creator’s pages and the blocks on each, in display order.
PagesAPI.pagesList() { (response, error) in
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

# **pagesLock**
```swift
    open class func pagesLock(pageId: String, pagesLockRequest: PagesLockRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Password-protect a page. Omit password to change only the hint; null removes the lock.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesLockRequest = pages_lock_request(password: "password_example", hint: "hint_example") // PagesLockRequest | 

// Password-protect a page. Omit password to change only the hint; null removes the lock.
PagesAPI.pagesLock(pageId: pageId, pagesLockRequest: pagesLockRequest) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesLockRequest** | [**PagesLockRequest**](PagesLockRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesMain**
```swift
    open class func pagesMain(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The main page in editing order, with its blocks and links.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The main page in editing order, with its blocks and links.
PagesAPI.pagesMain() { (response, error) in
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

# **pagesPublish**
```swift
    open class func pagesPublish(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a page on the public internet.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// Put a page on the public internet.
PagesAPI.pagesPublish(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesSettings**
```swift
    open class func pagesSettings(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A page’s search title and description, custom CSS, branding, password lock and per-block audiences.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
PagesAPI.pagesSettings(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesTheme**
```swift
    open class func pagesTheme(pageId: String, pagesThemeRequest: PagesThemeRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme: layout, colours, background and font, as pages.main returns it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesThemeRequest = pages_theme_request(theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123)) // PagesThemeRequest | 

// Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
PagesAPI.pagesTheme(pageId: pageId, pagesThemeRequest: pagesThemeRequest) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesThemeRequest** | [**PagesThemeRequest**](PagesThemeRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesUnpublish**
```swift
    open class func pagesUnpublish(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Take a page offline.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// Take a page offline.
PagesAPI.pagesUnpublish(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesUpdate**
```swift
    open class func pagesUpdate(pageId: String, pagesUpdateRequest: PagesUpdateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesUpdateRequest = pages_update_request(seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", customCss: "customCss_example", hideBranding: false) // PagesUpdateRequest | 

// Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).
PagesAPI.pagesUpdate(pageId: pageId, pagesUpdateRequest: pagesUpdateRequest) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesUpdateRequest** | [**PagesUpdateRequest**](PagesUpdateRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

