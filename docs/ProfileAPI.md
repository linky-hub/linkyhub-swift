# ProfileAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**profileAvatarDelete**](ProfileAPI.md#profileavatardelete) | **DELETE** /me/avatar | Remove the avatar.
[**profileAvatarUpload**](ProfileAPI.md#profileavatarupload) | **POST** /me/avatar | Replace the avatar (multipart, part \&quot;file\&quot;; ≤8 MB; 10 avatar uploads an hour).
[**profileGet**](ProfileAPI.md#profileget) | **GET** /me | The creator this token acts for: id, username, display name, avatar and public URL. Never their email.
[**profileSettingsGet**](ProfileAPI.md#profilesettingsget) | **GET** /me/settings | Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.
[**profileSettingsUpdate**](ProfileAPI.md#profilesettingsupdate) | **PATCH** /me/settings | Change the timezone or language. Name, bio and social links are PATCH /me.
[**profileUpdate**](ProfileAPI.md#profileupdate) | **PATCH** /me | Change the display name, bio or social links. Social links replace the whole set.
[**profileUsernameCheck**](ProfileAPI.md#profileusernamecheck) | **GET** /me/username | Whether a username is valid and free for this creator.
[**profileUsernameUpdate**](ProfileAPI.md#profileusernameupdate) | **PUT** /me/username | Change the username. The page moves to the new address and old links to it stop working.


# **profileAvatarDelete**
```swift
    open class func profileAvatarDelete(idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove the avatar.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove the avatar.
ProfileAPI.profileAvatarDelete(idempotencyKey: idempotencyKey) { (response, error) in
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
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileAvatarUpload**
```swift
    open class func profileAvatarUpload(file: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace the avatar (multipart, part \"file\"; ≤8 MB; 10 avatar uploads an hour).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let file = "file_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace the avatar (multipart, part \"file\"; ≤8 MB; 10 avatar uploads an hour).
ProfileAPI.profileAvatarUpload(file: file, idempotencyKey: idempotencyKey) { (response, error) in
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
 **file** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileGet**
```swift
    open class func profileGet(completion: @escaping (_ data: ProfileGet200Response?, _ error: Error?) -> Void)
```

The creator this token acts for: id, username, display name, avatar and public URL. Never their email.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The creator this token acts for: id, username, display name, avatar and public URL. Never their email.
ProfileAPI.profileGet() { (response, error) in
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

[**ProfileGet200Response**](ProfileGet200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileSettingsGet**
```swift
    open class func profileSettingsGet(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.
ProfileAPI.profileSettingsGet() { (response, error) in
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

# **profileSettingsUpdate**
```swift
    open class func profileSettingsUpdate(profileSettingsUpdateRequest: ProfileSettingsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change the timezone or language. Name, bio and social links are PATCH /me.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let profileSettingsUpdateRequest = profile_settings_update_request(timezone: "timezone_example", language: "language_example") // ProfileSettingsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change the timezone or language. Name, bio and social links are PATCH /me.
ProfileAPI.profileSettingsUpdate(profileSettingsUpdateRequest: profileSettingsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **profileSettingsUpdateRequest** | [**ProfileSettingsUpdateRequest**](ProfileSettingsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileUpdate**
```swift
    open class func profileUpdate(profileUpdateRequest: ProfileUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change the display name, bio or social links. Social links replace the whole set.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let profileUpdateRequest = profile_update_request(displayName: "displayName_example", bio: "bio_example", socialLinks: [profile_update_request_socialLinks_inner(platform: "platform_example", url: "url_example")]) // ProfileUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change the display name, bio or social links. Social links replace the whole set.
ProfileAPI.profileUpdate(profileUpdateRequest: profileUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **profileUpdateRequest** | [**ProfileUpdateRequest**](ProfileUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileUsernameCheck**
```swift
    open class func profileUsernameCheck(username: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Whether a username is valid and free for this creator.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let username = "username_example" // String | 

// Whether a username is valid and free for this creator.
ProfileAPI.profileUsernameCheck(username: username) { (response, error) in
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
 **username** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileUsernameUpdate**
```swift
    open class func profileUsernameUpdate(profileUsernameUpdateRequest: ProfileUsernameUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change the username. The page moves to the new address and old links to it stop working.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let profileUsernameUpdateRequest = profile_username_update_request(username: "username_example") // ProfileUsernameUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change the username. The page moves to the new address and old links to it stop working.
ProfileAPI.profileUsernameUpdate(profileUsernameUpdateRequest: profileUsernameUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **profileUsernameUpdateRequest** | [**ProfileUsernameUpdateRequest**](ProfileUsernameUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

