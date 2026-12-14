# TranslationsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**translationsDelete**](TranslationsAPI.md#translationsdelete) | **DELETE** /page/translations/{locale} | Delete a translation.
[**translationsGetBlock**](TranslationsAPI.md#translationsgetblock) | **GET** /page/translations/{locale}/blocks/{blockId} | One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).
[**translationsList**](TranslationsAPI.md#translationslist) | **GET** /page/translations | The main page’s language, its translations, which settings of each block are translatable, and the supported languages.
[**translationsSave**](TranslationsAPI.md#translationssave) | **PUT** /page/translations/{locale} | Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
[**translationsSetBlock**](TranslationsAPI.md#translationssetblock) | **PUT** /page/translations/{locale}/blocks/{blockId} | Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.
[**translationsSetDefault**](TranslationsAPI.md#translationssetdefault) | **PUT** /page/locale | Set the language the main page is written in.


# **translationsDelete**
```swift
    open class func translationsDelete(locale: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete a translation.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete a translation.
TranslationsAPI.translationsDelete(locale: locale, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **translationsGetBlock**
```swift
    open class func translationsGetBlock(locale: String, blockId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 
let blockId = "blockId_example" // String | 

// One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).
TranslationsAPI.translationsGetBlock(locale: locale, blockId: blockId) { (response, error) in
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
 **blockId** | **String** |  | 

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
    open class func translationsSave(locale: String, translationsSaveRequest: TranslationsSaveRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 
let translationsSaveRequest = translations_save_request(profileOverrides: translations_save_request_profileOverrides(displayName: "displayName_example", bio: "bio_example", labels: translations_save_request_profileOverrides_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), ogImageUrl: "ogImageUrl_example", ogImageAlt: "ogImageAlt_example"), blockOverrides: "TODO", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", isPublished: false) // TranslationsSaveRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
TranslationsAPI.translationsSave(locale: locale, translationsSaveRequest: translationsSaveRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **translationsSetBlock**
```swift
    open class func translationsSetBlock(locale: String, blockId: String, translationsSetBlockRequest: TranslationsSetBlockRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let locale = "locale_example" // String | 
let blockId = "blockId_example" // String | 
let translationsSetBlockRequest = translations_setBlock_request(overrides: "TODO") // TranslationsSetBlockRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.
TranslationsAPI.translationsSetBlock(locale: locale, blockId: blockId, translationsSetBlockRequest: translationsSetBlockRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **translationsSetBlockRequest** | [**TranslationsSetBlockRequest**](TranslationsSetBlockRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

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
    open class func translationsSetDefault(translationsSetDefaultRequest: TranslationsSetDefaultRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Set the language the main page is written in.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let translationsSetDefaultRequest = translations_setDefault_request(locale: "locale_example") // TranslationsSetDefaultRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Set the language the main page is written in.
TranslationsAPI.translationsSetDefault(translationsSetDefaultRequest: translationsSetDefaultRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

