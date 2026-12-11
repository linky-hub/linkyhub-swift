# PagesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**pagesApply**](PagesAPI.md#pagesapply) | **POST** /pages/{pageId}/apply | Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
[**pagesApplyTemplate**](PagesAPI.md#pagesapplytemplate) | **POST** /pages/{pageId}/template | Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
[**pagesClickWebhookGet**](PagesAPI.md#pagesclickwebhookget) | **GET** /pages/{pageId}/click-webhook | The page’s outgoing click webhook: its URL, and the secret masked (null when none).
[**pagesClickWebhookRotate**](PagesAPI.md#pagesclickwebhookrotate) | **POST** /pages/{pageId}/click-webhook/rotate | Replace the click webhook’s secret; the new one is returned once and the old one stops working.
[**pagesClickWebhookSet**](PagesAPI.md#pagesclickwebhookset) | **PUT** /pages/{pageId}/click-webhook | Send link clicks on this page to your URL, batched (POST JSON {event:\&quot;link.clicked\&quot;, events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed with HMAC-SHA256 in x-linkyhub-signature: sha256&#x3D;&lt;hex&gt;. A new secret is returned in full once; null url removes the webhook.
[**pagesClickWebhookTest**](PagesAPI.md#pagesclickwebhooktest) | **POST** /pages/{pageId}/click-webhook/test | Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
[**pagesExport**](PagesAPI.md#pagesexport) | **GET** /pages/{pageId}/export | The live page as a spec. Blocks without a key are given one (&#x60;link-1&#x60;, …) and it is saved, so applying the export changes nothing.
[**pagesList**](PagesAPI.md#pageslist) | **GET** /pages | The creator’s pages and the blocks on each, in display order.
[**pagesLock**](PagesAPI.md#pageslock) | **PUT** /pages/{pageId}/lock | Password-protect a page. Omit password to change only the hint; null removes the lock.
[**pagesMain**](PagesAPI.md#pagesmain) | **GET** /page | The main page in editing order, with its blocks and links.
[**pagesMotion**](PagesAPI.md#pagesmotion) | **PUT** /pages/{pageId}/motion | Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
[**pagesPlan**](PagesAPI.md#pagesplan) | **POST** /pages/{pageId}/plan | What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
[**pagesPublish**](PagesAPI.md#pagespublish) | **POST** /pages/{pageId}/publish | Put a page on the public internet.
[**pagesRender**](PagesAPI.md#pagesrender) | **GET** /pages/{pageId}/render | The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
[**pagesResponsive**](PagesAPI.md#pagesresponsive) | **PUT** /pages/{pageId}/responsive | Theme per device (mobile &lt; 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
[**pagesSettings**](PagesAPI.md#pagessettings) | **GET** /pages/{pageId}/settings | A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
[**pagesTheme**](PagesAPI.md#pagestheme) | **PUT** /pages/{pageId}/theme | Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
[**pagesUnpublish**](PagesAPI.md#pagesunpublish) | **POST** /pages/{pageId}/unpublish | Take a page offline.
[**pagesUpdate**](PagesAPI.md#pagesupdate) | **PATCH** /pages/{pageId} | Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).


# **pagesApply**
```swift
    open class func pagesApply(pageId: String, pagesApplyRequest: PagesApplyRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesApplyRequest = pages_apply_request(spec: pages_apply_request_spec(username: "username_example", profile: pages_plan_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), theme: pages_plan_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingWeight: "headingWeight_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil), components: pages_theme_request_theme_components(inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, surfaces: nil, widgets: nil, spacing: nil)), seo: pages_plan_request_seo(title: "title_example", description: "description_example", image: "image_example"), hideBranding: false, site: "site_example", linkSettings: pages_plan_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"]), blocks: [pages_plan_request_blocks_inner(key: "key_example", type: "type_example", settings: 123, style: pages_plan_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, fontFamily: "fontFamily_example", align: "align_example", animation: "animation_example", device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123)), visible: false, responsive: pages_plan_request_blocks_inner_responsive(mobile: 123, desktop: 123), translations: "TODO")]), prune: false, pruneFields: false, allowEmpty: false, draft: false, publish: false) // PagesApplyRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
PagesAPI.pagesApply(pageId: pageId, pagesApplyRequest: pagesApplyRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pagesApplyRequest** | [**PagesApplyRequest**](PagesApplyRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesApplyTemplate**
```swift
    open class func pagesApplyTemplate(pageId: String, pagesApplyTemplateRequest: PagesApplyTemplateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesApplyTemplateRequest = pages_applyTemplate_request(templateId: "templateId_example") // PagesApplyTemplateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
PagesAPI.pagesApplyTemplate(pageId: pageId, pagesApplyTemplateRequest: pagesApplyTemplateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookGet**
```swift
    open class func pagesClickWebhookGet(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page’s outgoing click webhook: its URL, and the secret masked (null when none).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// The page’s outgoing click webhook: its URL, and the secret masked (null when none).
PagesAPI.pagesClickWebhookGet(pageId: pageId) { (response, error) in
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

# **pagesClickWebhookRotate**
```swift
    open class func pagesClickWebhookRotate(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace the click webhook’s secret; the new one is returned once and the old one stops working.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace the click webhook’s secret; the new one is returned once and the old one stops working.
PagesAPI.pagesClickWebhookRotate(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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

# **pagesClickWebhookSet**
```swift
    open class func pagesClickWebhookSet(pageId: String, pagesClickWebhookSetRequest: PagesClickWebhookSetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed with HMAC-SHA256 in x-linkyhub-signature: sha256=<hex>. A new secret is returned in full once; null url removes the webhook.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesClickWebhookSetRequest = pages_clickWebhook_set_request(url: "url_example", secret: "secret_example") // PagesClickWebhookSetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed with HMAC-SHA256 in x-linkyhub-signature: sha256=<hex>. A new secret is returned in full once; null url removes the webhook.
PagesAPI.pagesClickWebhookSet(pageId: pageId, pagesClickWebhookSetRequest: pagesClickWebhookSetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pagesClickWebhookSetRequest** | [**PagesClickWebhookSetRequest**](PagesClickWebhookSetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookTest**
```swift
    open class func pagesClickWebhookTest(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
PagesAPI.pagesClickWebhookTest(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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

# **pagesExport**
```swift
    open class func pagesExport(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.
PagesAPI.pagesExport(pageId: pageId) { (response, error) in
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
    open class func pagesLock(pageId: String, pagesLockRequest: PagesLockRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Password-protect a page. Omit password to change only the hint; null removes the lock.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesLockRequest = pages_lock_request(password: "password_example", hint: "hint_example") // PagesLockRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Password-protect a page. Omit password to change only the hint; null removes the lock.
PagesAPI.pagesLock(pageId: pageId, pagesLockRequest: pagesLockRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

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

# **pagesMotion**
```swift
    open class func pagesMotion(pageId: String, pagesMotionRequest: PagesMotionRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesMotionRequest = pages_motion_request(motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false)) // PagesMotionRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
PagesAPI.pagesMotion(pageId: pageId, pagesMotionRequest: pagesMotionRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pagesMotionRequest** | [**PagesMotionRequest**](PagesMotionRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesPlan**
```swift
    open class func pagesPlan(pageId: String, pagesPlanRequest: PagesPlanRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesPlanRequest = pages_plan_request(username: "username_example", profile: pages_plan_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), theme: pages_plan_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingWeight: "headingWeight_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil), components: pages_theme_request_theme_components(inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, surfaces: nil, widgets: nil, spacing: nil)), seo: pages_plan_request_seo(title: "title_example", description: "description_example", image: "image_example"), hideBranding: false, site: "site_example", linkSettings: pages_plan_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"]), blocks: [pages_plan_request_blocks_inner(key: "key_example", type: "type_example", settings: 123, style: pages_plan_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, fontFamily: "fontFamily_example", align: "align_example", animation: "animation_example", device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123)), visible: false, responsive: pages_plan_request_blocks_inner_responsive(mobile: 123, desktop: 123), translations: "TODO")], prune: false, pruneFields: false, allowEmpty: false, draft: false) // PagesPlanRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
PagesAPI.pagesPlan(pageId: pageId, pagesPlanRequest: pagesPlanRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pagesPlanRequest** | [**PagesPlanRequest**](PagesPlanRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesPublish**
```swift
    open class func pagesPublish(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a page on the public internet.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Put a page on the public internet.
PagesAPI.pagesPublish(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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

# **pagesRender**
```swift
    open class func pagesRender(pageId: String, draft: Bool? = nil, width: Int? = nil, height: Int? = nil, scheme: Scheme_pagesRender? = nil, format: Format_pagesRender? = nil, freeze: Bool? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let draft = true // Bool |  (optional)
let width = 987 // Int |  (optional)
let height = 987 // Int |  (optional)
let scheme = "scheme_example" // String |  (optional)
let format = "format_example" // String |  (optional)
let freeze = true // Bool |  (optional)

// The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
PagesAPI.pagesRender(pageId: pageId, draft: draft, width: width, height: height, scheme: scheme, format: format, freeze: freeze) { (response, error) in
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
 **draft** | **Bool** |  | [optional] 
 **width** | **Int** |  | [optional] 
 **height** | **Int** |  | [optional] 
 **scheme** | **String** |  | [optional] 
 **format** | **String** |  | [optional] 
 **freeze** | **Bool** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesResponsive**
```swift
    open class func pagesResponsive(pageId: String, pagesResponsiveRequest: PagesResponsiveRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesResponsiveRequest = pages_responsive_request(responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil)) // PagesResponsiveRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
PagesAPI.pagesResponsive(pageId: pageId, pagesResponsiveRequest: pagesResponsiveRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pagesResponsiveRequest** | [**PagesResponsiveRequest**](PagesResponsiveRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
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
    open class func pagesTheme(pageId: String, pagesThemeRequest: PagesThemeRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme: layout, colours, background and font, as pages.main returns it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesThemeRequest = pages_theme_request(theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingWeight: "headingWeight_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil), components: pages_theme_request_theme_components(inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, surfaces: nil, widgets: nil, spacing: nil)), draft: false) // PagesThemeRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
PagesAPI.pagesTheme(pageId: pageId, pagesThemeRequest: pagesThemeRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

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
    open class func pagesUnpublish(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Take a page offline.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Take a page offline.
PagesAPI.pagesUnpublish(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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

# **pagesUpdate**
```swift
    open class func pagesUpdate(pageId: String, pagesUpdateRequest: PagesUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesUpdateRequest = pages_update_request(seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", ogImageUrl: "ogImageUrl_example", customCss: "customCss_example", hideBranding: false, linkSettings: pages_update_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"])) // PagesUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).
PagesAPI.pagesUpdate(pageId: pageId, pagesUpdateRequest: pagesUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

