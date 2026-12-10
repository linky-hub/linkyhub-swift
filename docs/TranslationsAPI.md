# TranslationsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**translationsDelete**](TranslationsAPI.md#translationsdelete) | **DELETE** /page/translations/{locale} | Delete a translation.
[**translationsList**](TranslationsAPI.md#translationslist) | **GET** /page/translations | The main page’s language, its translations, which settings of each block are translatable, and the supported languages.
[**translationsSave**](TranslationsAPI.md#translationssave) | **PUT** /page/translations/{locale} | Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
[**translationsSetDefault**](TranslationsAPI.md#translationssetdefault) | **PUT** /page/locale | Set the language the main page is written in.


# **translationsDelete**
```swift
    open class func translationsDelete(locale: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a translation.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 

// Delete a translation.
TranslationsAPI.translationsDelete(locale: locale) { (response, error) in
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
 **locale** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **translationsList**
```swift
    open class func translationsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

The main page’s language, its translations, which settings of each block are translatable, and the supported languages.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The main page’s language, its translations, which settings of each block are translatable, and the supported languages.
TranslationsAPI.translationsList() { (response, error) in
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

# **translationsSave**
```swift
    open class func translationsSave(locale: String, translationsSaveRequest: TranslationsSaveRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 
let translationsSaveRequest = translations_save_request(profileOverrides: translations_save_request_profileOverrides(displayName: "displayName_example", bio: "bio_example"), blockOverrides: "TODO", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", isPublished: false) // TranslationsSaveRequest | 

// Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
TranslationsAPI.translationsSave(locale: locale, translationsSaveRequest: translationsSaveRequest) { (response, error) in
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
 **locale** | **String** |  | 
 **translationsSaveRequest** | [**TranslationsSaveRequest**](TranslationsSaveRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **translationsSetDefault**
```swift
    open class func translationsSetDefault(translationsSetDefaultRequest: TranslationsSetDefaultRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Set the language the main page is written in.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let translationsSetDefaultRequest = translations_setDefault_request(locale: "locale_example") // TranslationsSetDefaultRequest | 

// Set the language the main page is written in.
TranslationsAPI.translationsSetDefault(translationsSetDefaultRequest: translationsSetDefaultRequest) { (response, error) in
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
 **translationsSetDefaultRequest** | [**TranslationsSetDefaultRequest**](TranslationsSetDefaultRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

