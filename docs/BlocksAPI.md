# BlocksAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**blocksAudience**](BlocksAPI.md#blocksaudience) | **PUT** /blocks/{blockId}/audience | Show a block only to some countries or devices. Empty lists show it to everyone.
[**blocksConnectChat**](BlocksAPI.md#blocksconnectchat) | **POST** /blocks/{blockId}/chat | Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
[**blocksCreate**](BlocksAPI.md#blockscreate) | **POST** /pages/{pageId}/blocks | Add a block to a page, after another block or at the end. Visible as soon as the page is published.
[**blocksDelete**](BlocksAPI.md#blocksdelete) | **DELETE** /blocks/{blockId} | Remove a block. A product block takes its product with it.
[**blocksDuplicate**](BlocksAPI.md#blocksduplicate) | **POST** /blocks/{blockId}/duplicate | Copy a block, placing the copy straight after it.
[**blocksMove**](BlocksAPI.md#blocksmove) | **POST** /blocks/{blockId}/move | Move a block between two others. Positions are computed here; never send one.
[**blocksPassword**](BlocksAPI.md#blockspassword) | **PUT** /blocks/{blockId}/password | Put a password on a link block, or null to remove it.
[**blocksStyle**](BlocksAPI.md#blocksstyle) | **PUT** /blocks/{blockId}/style | Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \&quot;grid2\&quot; } }) checked against the block’s schema. null clears it.
[**blocksTypes**](BlocksAPI.md#blockstypes) | **GET** /block-types | Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.
[**blocksUpdate**](BlocksAPI.md#blocksupdate) | **PATCH** /blocks/{blockId} | Change a block’s settings, hide or show it, or schedule when it is visible.


# **blocksAudience**
```swift
    open class func blocksAudience(blockId: String, blocksAudienceRequest: BlocksAudienceRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Show a block only to some countries or devices. Empty lists show it to everyone.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksAudienceRequest = blocks_audience_request(countries: ["countries_example"], devices: ["devices_example"]) // BlocksAudienceRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Show a block only to some countries or devices. Empty lists show it to everyone.
BlocksAPI.blocksAudience(blockId: blockId, blocksAudienceRequest: blocksAudienceRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **blocksAudienceRequest** | [**BlocksAudienceRequest**](BlocksAudienceRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksConnectChat**
```swift
    open class func blocksConnectChat(blockId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
BlocksAPI.blocksConnectChat(blockId: blockId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksCreate**
```swift
    open class func blocksCreate(pageId: String, blocksCreateRequest: BlocksCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Add a block to a page, after another block or at the end. Visible as soon as the page is published.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let blocksCreateRequest = blocks_create_request(type: "type_example", afterBlockId: "afterBlockId_example", settings: 123, style: blocks_create_request_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_create_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_create_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123)), dryRun: false, allowEmpty: false) // BlocksCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Add a block to a page, after another block or at the end. Visible as soon as the page is published.
BlocksAPI.blocksCreate(pageId: pageId, blocksCreateRequest: blocksCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blocksCreateRequest** | [**BlocksCreateRequest**](BlocksCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksDelete**
```swift
    open class func blocksDelete(blockId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove a block. A product block takes its product with it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove a block. A product block takes its product with it.
BlocksAPI.blocksDelete(blockId: blockId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksDuplicate**
```swift
    open class func blocksDuplicate(blockId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Copy a block, placing the copy straight after it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Copy a block, placing the copy straight after it.
BlocksAPI.blocksDuplicate(blockId: blockId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksMove**
```swift
    open class func blocksMove(blockId: String, blocksMoveRequest: BlocksMoveRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Move a block between two others. Positions are computed here; never send one.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksMoveRequest = blocks_move_request(beforeId: "beforeId_example", afterId: "afterId_example") // BlocksMoveRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Move a block between two others. Positions are computed here; never send one.
BlocksAPI.blocksMove(blockId: blockId, blocksMoveRequest: blocksMoveRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **blocksMoveRequest** | [**BlocksMoveRequest**](BlocksMoveRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksPassword**
```swift
    open class func blocksPassword(blockId: String, blocksPasswordRequest: BlocksPasswordRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a password on a link block, or null to remove it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksPasswordRequest = blocks_password_request(password: "password_example") // BlocksPasswordRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Put a password on a link block, or null to remove it.
BlocksAPI.blocksPassword(blockId: blockId, blocksPasswordRequest: blocksPasswordRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **blocksPasswordRequest** | [**BlocksPasswordRequest**](BlocksPasswordRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksStyle**
```swift
    open class func blocksStyle(blockId: String, blocksStyleRequest: BlocksStyleRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \"grid2\" } }) checked against the block’s schema. null clears it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksStyleRequest = blocks_style_request(style: drafts_save_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_update_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_update_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123))) // BlocksStyleRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \"grid2\" } }) checked against the block’s schema. null clears it.
BlocksAPI.blocksStyle(blockId: blockId, blocksStyleRequest: blocksStyleRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **blocksStyleRequest** | [**BlocksStyleRequest**](BlocksStyleRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksTypes**
```swift
    open class func blocksTypes(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.
BlocksAPI.blocksTypes() { (response, error) in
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

# **blocksUpdate**
```swift
    open class func blocksUpdate(blockId: String, blocksUpdateRequest: BlocksUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a block’s settings, hide or show it, or schedule when it is visible.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksUpdateRequest = blocks_update_request(settings: 123, hidden: false, style: blocks_update_request_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_update_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_update_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123)), visibleFrom: Date(), visibleUntil: Date(), dryRun: false, allowEmpty: false) // BlocksUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change a block’s settings, hide or show it, or schedule when it is visible.
BlocksAPI.blocksUpdate(blockId: blockId, blocksUpdateRequest: blocksUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **blockId** | **String** |  | 
 **blocksUpdateRequest** | [**BlocksUpdateRequest**](BlocksUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

