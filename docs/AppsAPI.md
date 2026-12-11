# AppsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**appsCreate**](AppsAPI.md#appscreate) | **POST** /apps | Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.
[**appsDelete**](AppsAPI.md#appsdelete) | **DELETE** /apps/{appId} | Delete the app. Every token it holds stops working and every creator who connected it is disconnected.
[**appsGet**](AppsAPI.md#appsget) | **GET** /apps/{appId} | One of this account’s OAuth apps.
[**appsList**](AppsAPI.md#appslist) | **GET** /apps | The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.
[**appsRotateSecret**](AppsAPI.md#appsrotatesecret) | **POST** /apps/{appId}/rotate-secret | A new client secret, returned once. The old one keeps working for 24 hours.
[**appsSubmit**](AppsAPI.md#appssubmit) | **POST** /apps/{appId}/submit | Ask Linky Hub to review the app. Once approved, any creator can connect it.
[**appsUpdate**](AppsAPI.md#appsupdate) | **PATCH** /apps/{appId} | Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.
[**appsWebhookDelete**](AppsAPI.md#appswebhookdelete) | **DELETE** /apps/{appId}/webhook | Remove the app’s webhook. Deliveries stop.
[**appsWebhookGet**](AppsAPI.md#appswebhookget) | **GET** /apps/{appId}/webhook | The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.
[**appsWebhookRotateSecret**](AppsAPI.md#appswebhookrotatesecret) | **POST** /apps/{appId}/webhook/rotate-secret | A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).
[**appsWebhookSet**](AppsAPI.md#appswebhookset) | **PUT** /apps/{appId}/webhook | Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.
[**appsWebhookTest**](AppsAPI.md#appswebhooktest) | **POST** /apps/{appId}/webhook/test | Send one signed &#x60;ping&#x60; event to the webhook URL, about your own account. The answer describes the delivery attempt.


# **appsCreate**
```swift
    open class func appsCreate(appsCreateRequest: AppsCreateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appsCreateRequest = apps_create_request(slug: "slug_example", name: "name_example", tagline: "tagline_example", description: "description_example", homepageUrl: "homepageUrl_example", widgetUrl: "widgetUrl_example", redirectUris: ["redirectUris_example"], category: "category_example", scopes: ["scopes_example"], isPublic: false, acceptTerms: 123) // AppsCreateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.
AppsAPI.appsCreate(appsCreateRequest: appsCreateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appsCreateRequest** | [**AppsCreateRequest**](AppsCreateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsDelete**
```swift
    open class func appsDelete(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Delete the app. Every token it holds stops working and every creator who connected it is disconnected.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Delete the app. Every token it holds stops working and every creator who connected it is disconnected.
AppsAPI.appsDelete(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsGet**
```swift
    open class func appsGet(appId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One of this account’s OAuth apps.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 

// One of this account’s OAuth apps.
AppsAPI.appsGet(appId: appId) { (response, error) in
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
 **appId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsList**
```swift
    open class func appsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.
AppsAPI.appsList() { (response, error) in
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

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsRotateSecret**
```swift
    open class func appsRotateSecret(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A new client secret, returned once. The old one keeps working for 24 hours.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// A new client secret, returned once. The old one keeps working for 24 hours.
AppsAPI.appsRotateSecret(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsSubmit**
```swift
    open class func appsSubmit(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Ask Linky Hub to review the app. Once approved, any creator can connect it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Ask Linky Hub to review the app. Once approved, any creator can connect it.
AppsAPI.appsSubmit(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsUpdate**
```swift
    open class func appsUpdate(appId: String, appsUpdateRequest: AppsUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let appsUpdateRequest = apps_update_request(name: "name_example", tagline: "tagline_example", description: "description_example", homepageUrl: "homepageUrl_example", widgetUrl: "widgetUrl_example", redirectUris: ["redirectUris_example"], category: "category_example", scopes: ["scopes_example"]) // AppsUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.
AppsAPI.appsUpdate(appId: appId, appsUpdateRequest: appsUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **appsUpdateRequest** | [**AppsUpdateRequest**](AppsUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsWebhookDelete**
```swift
    open class func appsWebhookDelete(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Remove the app’s webhook. Deliveries stop.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Remove the app’s webhook. Deliveries stop.
AppsAPI.appsWebhookDelete(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsWebhookGet**
```swift
    open class func appsWebhookGet(appId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 

// The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.
AppsAPI.appsWebhookGet(appId: appId) { (response, error) in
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
 **appId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsWebhookRotateSecret**
```swift
    open class func appsWebhookRotateSecret(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).
AppsAPI.appsWebhookRotateSecret(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsWebhookSet**
```swift
    open class func appsWebhookSet(appId: String, appsWebhookSetRequest: AppsWebhookSetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let appsWebhookSetRequest = apps_webhook_set_request(url: "url_example", events: ["events_example"]) // AppsWebhookSetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.
AppsAPI.appsWebhookSet(appId: appId, appsWebhookSetRequest: appsWebhookSetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **appsWebhookSetRequest** | [**AppsWebhookSetRequest**](AppsWebhookSetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appsWebhookTest**
```swift
    open class func appsWebhookTest(appId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send one signed `ping` event to the webhook URL, about your own account. The answer describes the delivery attempt.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let appId = "appId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send one signed `ping` event to the webhook URL, about your own account. The answer describes the delivery attempt.
AppsAPI.appsWebhookTest(appId: appId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **appId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

