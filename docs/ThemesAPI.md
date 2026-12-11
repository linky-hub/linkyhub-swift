# ThemesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**themesExport**](ThemesAPI.md#themesexport) | **GET** /pages/{pageId}/theme/export | The page’s theme as a versioned, portable JSON file (format linkyhub.theme), optionally with its blocks.
[**themesImport**](ThemesAPI.md#themesimport) | **POST** /pages/{pageId}/theme/import | Apply a theme file from themes.export. Validated like any theme and block write (including Pro checks). Blocks replace the page’s only with includeBlocks. Live by default, with a revision to undo it; toDraft writes the draft instead.
[**themesSchema**](ThemesAPI.md#themesschema) | **GET** /theme-schema | Everything a theme can be: the theme fields as JSON Schema, layouts, button styles, fonts, background types with the backgroundConfig each takes, common layers/seasonal/dark-mode keys, the animated preset catalogue with params and defaults, ready-made theme presets, component look settings (inputs, controls, block buttons, surfaces, scrollbars, focus, spacing) with presets, and which values need Pro.


# **themesExport**
```swift
    open class func themesExport(pageId: String, includeBlocks: Bool? = nil, source: Source_themesExport? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page’s theme as a versioned, portable JSON file (format linkyhub.theme), optionally with its blocks.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let includeBlocks = true // Bool |  (optional)
let source = "source_example" // String |  (optional)

// The page’s theme as a versioned, portable JSON file (format linkyhub.theme), optionally with its blocks.
ThemesAPI.themesExport(pageId: pageId, includeBlocks: includeBlocks, source: source) { (response, error) in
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
 **includeBlocks** | **Bool** |  | [optional] 
 **source** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **themesImport**
```swift
    open class func themesImport(pageId: String, themesImportRequest: ThemesImportRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Apply a theme file from themes.export. Validated like any theme and block write (including Pro checks). Blocks replace the page’s only with includeBlocks. Live by default, with a revision to undo it; toDraft writes the draft instead.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let themesImportRequest = themes_import_request(document: themes_import_request_document(format: 123, version: 123, name: "name_example", exportedAt: Date(), theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingWeight: "headingWeight_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: false, progressBar: false, intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorTrail: false, colorSchemeToggle: false), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example"), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example"), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, modalBg: "modalBg_example", modalRadius: 123, modalAnimation: "modalAnimation_example", toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example"))), desktop: nil), components: pages_theme_request_theme_components(inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, surfaces: nil, widgets: nil, spacing: nil)), blocks: [themes_import_request_document_blocks_inner(key: "key_example", type: "type_example", settings: 123, style: drafts_save_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, fontFamily: "fontFamily_example", align: "align_example", animation: "animation_example", device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123)), hidden: false, locales: "TODO")], translations: [drafts_save_request_translations_inner(locale: "locale_example", profileOverrides: translations_save_request_profileOverrides(displayName: "displayName_example", bio: "bio_example"), seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", isPublished: false)]), includeBlocks: false, toDraft: false, dryRun: false) // ThemesImportRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Apply a theme file from themes.export. Validated like any theme and block write (including Pro checks). Blocks replace the page’s only with includeBlocks. Live by default, with a revision to undo it; toDraft writes the draft instead.
ThemesAPI.themesImport(pageId: pageId, themesImportRequest: themesImportRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **themesImportRequest** | [**ThemesImportRequest**](ThemesImportRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **themesSchema**
```swift
    open class func themesSchema(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Everything a theme can be: the theme fields as JSON Schema, layouts, button styles, fonts, background types with the backgroundConfig each takes, common layers/seasonal/dark-mode keys, the animated preset catalogue with params and defaults, ready-made theme presets, component look settings (inputs, controls, block buttons, surfaces, scrollbars, focus, spacing) with presets, and which values need Pro.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Everything a theme can be: the theme fields as JSON Schema, layouts, button styles, fonts, background types with the backgroundConfig each takes, common layers/seasonal/dark-mode keys, the animated preset catalogue with params and defaults, ready-made theme presets, component look settings (inputs, controls, block buttons, surfaces, scrollbars, focus, spacing) with presets, and which values need Pro.
ThemesAPI.themesSchema() { (response, error) in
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

