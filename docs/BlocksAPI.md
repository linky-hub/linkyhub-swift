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
[**blocksUpdate**](BlocksAPI.md#blocksupdate) | **PATCH** /blocks/{blockId} | Change a block’s settings, hide or show it, or schedule when it is visible.


# **blocksAudience**
```swift
    open class func blocksAudience(blockId: String, blocksAudienceRequest: BlocksAudienceRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Show a block only to some countries or devices. Empty lists show it to everyone.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksAudienceRequest = blocks_audience_request(countries: ["countries_example"], devices: ["devices_example"]) // BlocksAudienceRequest | 

// Show a block only to some countries or devices. Empty lists show it to everyone.
BlocksAPI.blocksAudience(blockId: blockId, blocksAudienceRequest: blocksAudienceRequest) { (response, error) in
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
    open class func blocksConnectChat(blockId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 

// Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
BlocksAPI.blocksConnectChat(blockId: blockId) { (response, error) in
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
    open class func blocksCreate(pageId: String, blocksCreateRequest: BlocksCreateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Add a block to a page, after another block or at the end. Visible as soon as the page is published.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let blocksCreateRequest = blocks_create_request(type: "type_example", afterBlockId: "afterBlockId_example", settings: 123) // BlocksCreateRequest | 

// Add a block to a page, after another block or at the end. Visible as soon as the page is published.
BlocksAPI.blocksCreate(pageId: pageId, blocksCreateRequest: blocksCreateRequest) { (response, error) in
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
    open class func blocksDelete(blockId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove a block. A product block takes its product with it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 

// Remove a block. A product block takes its product with it.
BlocksAPI.blocksDelete(blockId: blockId) { (response, error) in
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
    open class func blocksDuplicate(blockId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Copy a block, placing the copy straight after it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 

// Copy a block, placing the copy straight after it.
BlocksAPI.blocksDuplicate(blockId: blockId) { (response, error) in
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
    open class func blocksMove(blockId: String, blocksMoveRequest: BlocksMoveRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Move a block between two others. Positions are computed here; never send one.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksMoveRequest = blocks_move_request(beforeId: "beforeId_example", afterId: "afterId_example") // BlocksMoveRequest | 

// Move a block between two others. Positions are computed here; never send one.
BlocksAPI.blocksMove(blockId: blockId, blocksMoveRequest: blocksMoveRequest) { (response, error) in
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
    open class func blocksPassword(blockId: String, blocksPasswordRequest: BlocksPasswordRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a password on a link block, or null to remove it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksPasswordRequest = blocks_password_request(password: "password_example") // BlocksPasswordRequest | 

// Put a password on a link block, or null to remove it.
BlocksAPI.blocksPassword(blockId: blockId, blocksPasswordRequest: blocksPasswordRequest) { (response, error) in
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

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksUpdate**
```swift
    open class func blocksUpdate(blockId: String, blocksUpdateRequest: BlocksUpdateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a block’s settings, hide or show it, or schedule when it is visible.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let blockId = "blockId_example" // String | 
let blocksUpdateRequest = blocks_update_request(settings: 123, hidden: false, visibleFrom: Date(), visibleUntil: Date()) // BlocksUpdateRequest | 

// Change a block’s settings, hide or show it, or schedule when it is visible.
BlocksAPI.blocksUpdate(blockId: blockId, blocksUpdateRequest: blocksUpdateRequest) { (response, error) in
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

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

