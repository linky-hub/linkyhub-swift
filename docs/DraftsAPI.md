# DraftsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**draftsDiscard**](DraftsAPI.md#draftsdiscard) | **DELETE** /pages/{pageId}/draft | Throw the draft away. The live page is unchanged.
[**draftsGet**](DraftsAPI.md#draftsget) | **GET** /pages/{pageId}/draft | The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.
[**draftsPreview**](DraftsAPI.md#draftspreview) | **GET** /pages/{pageId}/draft/preview | A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.
[**draftsPublish**](DraftsAPI.md#draftspublish) | **POST** /pages/{pageId}/draft/publish | Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.
[**draftsRevokePreviews**](DraftsAPI.md#draftsrevokepreviews) | **POST** /pages/{pageId}/draft/preview/revoke | Revokes every preview link issued so far for this page; links made afterwards work as usual.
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

# **draftsRevokePreviews**
```swift
    open class func draftsRevokePreviews(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Revokes every preview link issued so far for this page; links made afterwards work as usual.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Revokes every preview link issued so far for this page; links made afterwards work as usual.
DraftsAPI.draftsRevokePreviews(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
let draftsSaveRequest = drafts_save_request(theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", bodyWeight: "bodyWeight_example", nameWeight: "nameWeight_example", buttonWeight: "buttonWeight_example", nameCase: "nameCase_example", headingCase: "headingCase_example", textWrap: "textWrap_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example", weight: 123, style: "style_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: pages_theme_request_theme_motion_reveal(style: "style_example", distancePx: 123, durationMs: 123, easing: "easing_example", staggerMs: 123, thresholdPct: 123, once: false), progressBar: false, progress: pages_theme_request_theme_motion_progress(position: "position_example", thickness: 123, color: "color_example", gradientTo: "gradientTo_example", track: "track_example"), intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", introStyle: pages_theme_request_theme_motion_introStyle(background: "background_example", logoSize: 123, logoShape: "logoShape_example", nameSize: 123, entrance: "entrance_example", exit: "exit_example", exitMs: 123, tagline: "tagline_example"), cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorStyle: pages_theme_request_theme_motion_cursorStyle(size: 123, color: "color_example", borderWidth: 123, smoothing: 123, blendMode: "blendMode_example", hoverScale: 123), cursorTrail: false, trail: pages_theme_request_theme_motion_trail(size: 123, color: "color_example", count: 123, spacingMs: 123), effects: false, effectsPreset: "effectsPreset_example", effectsDefaults: pages_theme_request_theme_motion_effectsDefaults(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), effectsIntensity: 123, effectsSpeed: 123, colorSchemeToggle: false, scheme: pages_theme_request_theme_motion_scheme(_default: "_default_example", toggle: pages_theme_request_theme_motion_scheme_toggle(enabled: false, placement: "placement_example", style: "style_example", size: 123), remember: "remember_example")), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", headingLetterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(text: pages_theme_request_theme_responsive_mobile_components_text(dimming: "dimming_example", disabledOpacity: "disabledOpacity_example", dateFormat: "dateFormat_example"), inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example", fontSize: 123, hoverBorderColor: "hoverBorderColor_example", labelColor: "labelColor_example", labelSize: 123), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, linkPadding: "linkPadding_example", shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example", autoText: "autoText_example", hover: "hover_example", hoverAmount: 123, hoverBg: "hoverBg_example", hoverText: "hoverText_example", linkHover: "linkHover_example", feedbackStyle: "feedbackStyle_example", pressScale: 123, transitionMs: 123, transitionEase: "transitionEase_example", loadingStyle: "loadingStyle_example", fontSize: 123, gap: 123, secondaryBorderWidth: 123, ghostHoverTint: 123), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, focusStyle: "focusStyle_example", focusOnClick: "focusOnClick_example", selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), scrollers: pages_theme_request_theme_responsive_mobile_components_scrollers(scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(corners: "corners_example", roundness: 123, cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, outlineColor: "outlineColor_example", outlineStrength: "outlineStrength_example", tintBg: "tintBg_example", tintStrength: "tintStrength_example", floatShadow: "floatShadow_example", shadowColor: "shadowColor_example", shadowStrength: 123, scrimBg: "scrimBg_example", scrimText: "scrimText_example", mediaBg: "mediaBg_example", dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, lightboxBg: "lightboxBg_example", lightboxBlur: 123, modalBg: "modalBg_example", modalText: "modalText_example", modalRadius: 123, modalAnimation: "modalAnimation_example", modalMs: 123, toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, toastPosition: "toastPosition_example", toastOffset: 123, toastDurationMs: 123, toastErrorBg: "toastErrorBg_example", toastErrorText: "toastErrorText_example", skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123, skeletonStyle: "skeletonStyle_example", skeletonMs: 123, cardHover: "cardHover_example"), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, arrowSize: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, handleBg: "handleBg_example", handleText: "handleText_example", liveBg: "liveBg_example", liveText: "liveText_example", deviceFrame: "deviceFrame_example", playButtonSize: "playButtonSize_example", playButtonShape: "playButtonShape_example", avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), commerce: pages_theme_request_theme_responsive_mobile_components_commerce(moneyLocale: "moneyLocale_example", moneyDisplay: "moneyDisplay_example", moneyDecimals: "moneyDecimals_example", chipSelected: "chipSelected_example", stepperShape: "stepperShape_example", weekStart: "weekStart_example", clock: "clock_example", orderTheme: "orderTheme_example"), sheet: pages_theme_request_theme_responsive_mobile_components_sheet(position: "position_example", maxWidth: 123, padding: 123, closeOnBackdrop: "closeOnBackdrop_example", swipeToClose: "swipeToClose_example", closeIcon: "closeIcon_example", closeStyle: "closeStyle_example", titleSize: "titleSize_example", showHandle: "showHandle_example"), behaviour: pages_theme_request_theme_responsive_mobile_components_behaviour(smoothScroll: "smoothScroll_example", anchorOffset: 123, scrollSnap: "scrollSnap_example", snapAlign: "snapAlign_example", accordionExclusive: "accordionExclusive_example", inAppBrowserEscape: "inAppBrowserEscape_example"), overlay: pages_theme_request_theme_responsive_mobile_components_overlay(popupWidth: "popupWidth_example", entranceMs: "entranceMs_example"), disclosure: pages_theme_request_theme_responsive_mobile_components_disclosure(openAnimation: "openAnimation_example", openMs: 123), motion: pages_theme_request_theme_responsive_mobile_components_motion(uiEase: "uiEase_example", uiSpeed: 123), feedback: pages_theme_request_theme_responsive_mobile_components_feedback(successColor: "successColor_example", style: "style_example", showIcon: "showIcon_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example", pagePaddingX: 123, pagePaddingTop: 123, pagePaddingBottom: 123, contentAlignV: "contentAlignV_example", bottomZoneGap: 123, bottomZoneItemGap: 123, cornerInset: 123, cornerGap: 123, cornerAnchor: "cornerAnchor_example"), jumpNav: pages_theme_request_theme_responsive_mobile_components_jumpNav(minSections: "minSections_example", style: "style_example", sticky: "sticky_example", activeHighlight: "activeHighlight_example", overflowMobile: "overflowMobile_example", overflowDesktop: "overflowDesktop_example", align: "align_example", stickyOffset: 123, stickyBackground: "stickyBackground_example"), look: pages_theme_request_theme_responsive_mobile_components_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), media: pages_theme_request_theme_responsive_mobile_components_media(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), labels: pages_theme_request_theme_responsive_mobile_components_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), pageSettings: pages_theme_request_theme_responsive_mobile_components_pageSettings(consent: pages_theme_request_theme_responsive_mobile_components_pageSettings_consent(mode: "mode_example", regions: "regions_example", rememberDays: 123, position: "position_example", style: "style_example", showReject: false, googleConsentMode: false, granular: false, provider: "provider_example", respectGpc: false, gpcScope: "gpcScope_example", euMode: "euMode_example", usMode: "usMode_example", otherMode: "otherMode_example", reopenLink: "reopenLink_example", doNotSellLink: false, clientGeo: false, cmpTimeoutMs: 123, lucidaMode: "lucidaMode_example", reloadOnWithdraw: false, records: false, recordRetentionMonths: 123, googleMode: "googleMode_example", googleUrlPassthrough: false, googleAdsDataRedaction: false, googleWaitForUpdate: 123, googleRegionDefaults: false), pixelEvents: pages_theme_request_theme_responsive_mobile_components_pageSettings_pixelEvents(pageView: false, linkClick: false, linkClickEvent: "linkClickEvent_example", emailSignup: false, checkout: false, purchase: false, serverSide: false), shareCard: pages_theme_request_theme_responsive_mobile_components_pageSettings_shareCard(layout: "layout_example", avatarShape: "avatarShape_example", showAvatar: false, showTagline: false, tagline: "tagline_example", titleSize: 123, overlay: 123, customImage: "customImage_example", imageFit: "imageFit_example", focalX: 123, focalY: 123, template: "template_example", buttons: 123, taglineLines: 123, safeArea: 123, squareSafe: false, squareVariant: false, blockPages: "blockPages_example", showPrice: false), seo: pages_theme_request_theme_responsive_mobile_components_pageSettings_seo(index: false, follow: false, noarchive: false, noimageindex: false, ogType: "ogType_example", twitterCard: "twitterCard_example", twitterHandle: "twitterHandle_example", ogImageAlt: "ogImageAlt_example", siteName: "siteName_example", twitterSite: "twitterSite_example", lockedPreview: "lockedPreview_example", shareImageHost: "shareImageHost_example", schemaType: "schemaType_example", schemaSameAs: "schemaSameAs_example", schemaBlocks: false, includeInSitemap: false, verifyGoogle: "verifyGoogle_example", verifyBing: "verifyBing_example", verifyPinterest: "verifyPinterest_example", verifyYandex: "verifyYandex_example", verifyFacebook: "verifyFacebook_example", titleSuffix: "titleSuffix_example", descriptionMaxLength: 123, ogLocale: false, canonical: "canonical_example", canonicalUrl: "canonicalUrl_example", siteRecheckDays: 123, aiCrawlers: "aiCrawlers_example", llmsTxt: false, indexNow: false, renameRedirectDays: 123, preloadHero: false, listInSitemap: false, sitemapPriority: 123, focusKeyword: "focusKeyword_example", checklist: false, publishWarnings: false, previewTargets: "previewTargets_example", structuredData: false), posts: pages_theme_request_theme_responsive_mobile_components_pageSettings_posts(enabled: false, rss: false, perPage: 123), ai: pages_theme_request_theme_responsive_mobile_components_pageSettings_ai(autoAlt: false, autoAltOverwrite: false, seoSuggest: false), unpublished: pages_theme_request_theme_responsive_mobile_components_pageSettings_unpublished(mode: "mode_example", launchAt: Date(), redirectUrl: "redirectUrl_example", collectEmails: false), languageSwitcher: pages_theme_request_theme_responsive_mobile_components_pageSettings_languageSwitcher(position: "position_example", style: "style_example", align: "align_example", label: "label_example", autoDetect: "autoDetect_example"), pageNav: pages_theme_request_theme_responsive_mobile_components_pageSettings_pageNav(enabled: false, position: "position_example", style: "style_example", align: "align_example", showInNav: false, label: "label_example"), footer: pages_theme_request_theme_responsive_mobile_components_pageSettings_footer(align: "align_example", spacing: 123, opacity: 123, links: [pages_theme_request_theme_responsive_mobile_components_pageSettings_footer_links_inner(label: "label_example", url: "url_example")]), redirects: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects(rules: [pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner(from: "from_example", to: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner_to(), status: "TODO")]), favicon: pages_theme_request_theme_responsive_mobile_components_pageSettings_favicon(source: "source_example", url: "url_example", emoji: "emoji_example", shape: "shape_example", background: "background_example", appleBackground: "appleBackground_example", applePadding: 123, fallback: "fallback_example"), notFound: pages_theme_request_theme_responsive_mobile_components_pageSettings_notFound(mode: "mode_example", linkUrl: "linkUrl_example", showCode: false), accessibility: pages_theme_request_theme_responsive_mobile_components_pageSettings_accessibility(reducedMotion: "reducedMotion_example", showMotionToggle: false), domain: pages_theme_request_theme_responsive_mobile_components_pageSettings_domain(redirectPlatformUrl: false, wwwPreference: "wwwPreference_example"), browserChrome: pages_theme_request_theme_responsive_mobile_components_pageSettings_browserChrome(themeColor: "themeColor_example", custom: "custom_example", darkThemeColor: "darkThemeColor_example", appleStatusBar: "appleStatusBar_example"), emptyState: pages_theme_request_theme_responsive_mobile_components_pageSettings_emptyState(show: false), preview: pages_theme_request_theme_responsive_mobile_components_pageSettings_preview(banner: "banner_example", note: "note_example"), pwa: pages_theme_request_theme_responsive_mobile_components_pageSettings_pwa(enabled: false, display: "display_example", shortName: "shortName_example", maskablePadding: 123), analytics: pages_theme_request_theme_responsive_mobile_components_pageSettings_analytics(linkDetailRange: "linkDetailRange_example", campaigns: false, geo: "geo_example", funnel: false, digest: "digest_example", digestRecipients: "digestRecipients_example", digestTopLinks: false, digestCountries: false), revisions: pages_theme_request_theme_responsive_mobile_components_pageSettings_revisions(retentionCount: 123, autoSnapshotOnPublish: false), automations: pages_theme_request_theme_responsive_mobile_components_pageSettings_automations(welcomeEmail: false, welcomeSubject: "welcomeSubject_example", welcomeBody: "welcomeBody_example", abandonedCheckout: false, abandonedDelayMinutes: 123, abandonedSubject: "abandonedSubject_example", abandonedBody: "abandonedBody_example"), cache: pages_theme_request_theme_responsive_mobile_components_pageSettings_cache(cdn: false, sMaxAge: 123, staleWhileRevalidate: 123, cloudflarePurge: false, cloudflarePurgeMode: "cloudflarePurgeMode_example"), csp: pages_theme_request_theme_responsive_mobile_components_pageSettings_csp(nonce: false)))), desktop: nil), components: pages_theme_request_theme_components(text: nil, inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, scrollers: nil, surfaces: nil, widgets: nil, commerce: nil, sheet: nil, behaviour: nil, overlay: nil, disclosure: nil, motion: nil, feedback: nil, spacing: nil, jumpNav: nil, look: nil, media: nil, labels: nil, pageSettings: nil)), blocks: [drafts_save_request_blocks_inner(id: "id_example", key: "key_example", type: "type_example", settings: 123, style: drafts_save_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_update_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_update_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [nil], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123)), hidden: false, locales: "TODO")], translations: [drafts_save_request_translations_inner(locale: "locale_example", profileOverrides: drafts_save_request_translations_inner_profileOverrides(displayName: "displayName_example", bio: "bio_example", labels: drafts_save_request_translations_inner_profileOverrides_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), ogImageUrl: "ogImageUrl_example", ogImageAlt: "ogImageAlt_example"), seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", isPublished: false)], profile: drafts_save_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), seo: drafts_save_request_seo(title: "title_example", description: "description_example", image: "image_example")) // DraftsSaveRequest | 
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

