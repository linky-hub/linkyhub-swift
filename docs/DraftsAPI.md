# DraftsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**draftsDiscard**](DraftsAPI.md#draftsdiscard) | **DELETE** /pages/{pageId}/draft | Throw the draft away. The live page is unchanged.
[**draftsGet**](DraftsAPI.md#draftsget) | **GET** /pages/{pageId}/draft | The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.
[**draftsPreview**](DraftsAPI.md#draftspreview) | **GET** /pages/{pageId}/draft/preview | A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.
[**draftsPublish**](DraftsAPI.md#draftspublish) | **POST** /pages/{pageId}/draft/publish | Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.
[**draftsSave**](DraftsAPI.md#draftssave) | **PUT** /pages/{pageId}/draft | Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).


# **draftsDiscard**
```swift
    open class func draftsDiscard(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Throw the draft away. The live page is unchanged.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Throw the draft away. The live page is unchanged.
DraftsAPI.draftsDiscard(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **draftsGet**
```swift
    open class func draftsGet(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.
DraftsAPI.draftsGet(pageId: pageId) { (response, error) in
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

# **draftsPreview**
```swift
    open class func draftsPreview(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.
DraftsAPI.draftsPreview(pageId: pageId) { (response, error) in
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

# **draftsPublish**
```swift
    open class func draftsPublish(pageId: String, draftsPublishRequest: DraftsPublishRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let draftsPublishRequest = drafts_publish_request(force: false) // DraftsPublishRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.
DraftsAPI.draftsPublish(pageId: pageId, draftsPublishRequest: draftsPublishRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **draftsPublishRequest** | [**DraftsPublishRequest**](DraftsPublishRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **draftsSave**
```swift
    open class func draftsSave(pageId: String, draftsSaveRequest: DraftsSaveRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let draftsSaveRequest = drafts_save_request(theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingWeight: "headingWeight_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil), components: pages_theme_request_theme_components(inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, surfaces: nil, widgets: nil, spacing: nil)), blocks: [drafts_save_request_blocks_inner(id: "id_example", key: "key_example", type: "type_example", settings: 123, style: drafts_save_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, fontFamily: "fontFamily_example", align: "align_example", animation: "animation_example", device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123)), hidden: false, locales: "TODO")], translations: [drafts_save_request_translations_inner(locale: "locale_example", profileOverrides: translations_save_request_profileOverrides(displayName: "displayName_example", bio: "bio_example"), seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", isPublished: false)], profile: drafts_save_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), seo: drafts_save_request_seo(title: "title_example", description: "description_example", image: "image_example")) // DraftsSaveRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).
DraftsAPI.draftsSave(pageId: pageId, draftsSaveRequest: draftsSaveRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **draftsSaveRequest** | [**DraftsSaveRequest**](DraftsSaveRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

