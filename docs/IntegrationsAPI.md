# IntegrationsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**integrationsDelete**](IntegrationsAPI.md#integrationsdelete) | **DELETE** /integrations/{provider} | Disconnect a newsletter integration.
[**integrationsList**](IntegrationsAPI.md#integrationslist) | **GET** /integrations | Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.
[**integrationsSet**](IntegrationsAPI.md#integrationsset) | **PUT** /integrations/{provider} | Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.


# **integrationsDelete**
```swift
    open class func integrationsDelete(provider: Provider_integrationsDelete, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Disconnect a newsletter integration.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let provider = "provider_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Disconnect a newsletter integration.
IntegrationsAPI.integrationsDelete(provider: provider, idempotencyKey: idempotencyKey) { (response, error) in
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
 **provider** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **integrationsList**
```swift
    open class func integrationsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.
IntegrationsAPI.integrationsList() { (response, error) in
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

# **integrationsSet**
```swift
    open class func integrationsSet(provider: Provider_integrationsSet, integrationsSetRequest: IntegrationsSetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let provider = "provider_example" // String | 
let integrationsSetRequest = integrations_set_request(credentials: integrations_set_request_credentials(apiKey: "apiKey_example", listId: "listId_example", serverPrefix: "serverPrefix_example", publicationId: "publicationId_example", webhookUrl: "webhookUrl_example", webhookSecret: "webhookSecret_example", tagApiKey: "tagApiKey_example")) // IntegrationsSetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.
IntegrationsAPI.integrationsSet(provider: provider, integrationsSetRequest: integrationsSetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **provider** | **String** |  | 
 **integrationsSetRequest** | [**IntegrationsSetRequest**](IntegrationsSetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

