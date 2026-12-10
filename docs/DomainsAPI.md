# DomainsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**domainsCreate**](DomainsAPI.md#domainscreate) | **POST** /domains | Connect a custom domain (Pro). Returns the TXT token to publish; then call domains.verify.
[**domainsDelete**](DomainsAPI.md#domainsdelete) | **DELETE** /domains/{domainId} | Disconnect a custom domain. The page stays at its Linky Hub address.
[**domainsList**](DomainsAPI.md#domainslist) | **GET** /domains | Custom domains, their status, and the DNS records each one needs.
[**domainsVerify**](DomainsAPI.md#domainsverify) | **POST** /domains/{domainId}/verify | Check the domain’s TXT and CNAME records and advance its status.


# **domainsCreate**
```swift
    open class func domainsCreate(domainsCreateRequest: DomainsCreateRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Connect a custom domain (Pro). Returns the TXT token to publish; then call domains.verify.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let domainsCreateRequest = domains_create_request(hostname: "hostname_example") // DomainsCreateRequest | 

// Connect a custom domain (Pro). Returns the TXT token to publish; then call domains.verify.
DomainsAPI.domainsCreate(domainsCreateRequest: domainsCreateRequest) { (response, error) in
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
 **domainsCreateRequest** | [**DomainsCreateRequest**](DomainsCreateRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domainsDelete**
```swift
    open class func domainsDelete(domainId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Disconnect a custom domain. The page stays at its Linky Hub address.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let domainId = "domainId_example" // String | 

// Disconnect a custom domain. The page stays at its Linky Hub address.
DomainsAPI.domainsDelete(domainId: domainId) { (response, error) in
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
 **domainId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domainsList**
```swift
    open class func domainsList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Custom domains, their status, and the DNS records each one needs.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// Custom domains, their status, and the DNS records each one needs.
DomainsAPI.domainsList() { (response, error) in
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

# **domainsVerify**
```swift
    open class func domainsVerify(domainId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Check the domain’s TXT and CNAME records and advance its status.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let domainId = "domainId_example" // String | 

// Check the domain’s TXT and CNAME records and advance its status.
DomainsAPI.domainsVerify(domainId: domainId) { (response, error) in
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
 **domainId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

