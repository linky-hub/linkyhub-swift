# AnalyticsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**analyticsEarnings**](AnalyticsAPI.md#analyticsearnings) | **GET** /analytics/earnings | The blocks that earned over a range, richest first, with revenue per click.
[**analyticsExport**](AnalyticsAPI.md#analyticsexport) | **GET** /analytics/export | The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.
[**analyticsGet**](AnalyticsAPI.md#analyticsget) | **GET** /analytics | Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.
[**analyticsLink**](AnalyticsAPI.md#analyticslink) | **GET** /analytics/links/{linkId} | One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.


# **analyticsEarnings**
```swift
    open class func analyticsEarnings(range: ModelRange_analyticsEarnings? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The blocks that earned over a range, richest first, with revenue per click.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let range = "range_example" // String |  (optional)

// The blocks that earned over a range, richest first, with revenue per click.
AnalyticsAPI.analyticsEarnings(range: range) { (response, error) in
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
 **range** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsExport**
```swift
    open class func analyticsExport(range: ModelRange_analyticsExport? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let range = "range_example" // String |  (optional)

// The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.
AnalyticsAPI.analyticsExport(range: range) { (response, error) in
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
 **range** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsGet**
```swift
    open class func analyticsGet(range: ModelRange_analyticsGet? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let range = "range_example" // String |  (optional)

// Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.
AnalyticsAPI.analyticsGet(range: range) { (response, error) in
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
 **range** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsLink**
```swift
    open class func analyticsLink(linkId: String, range: ModelRange_analyticsLink? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let linkId = "linkId_example" // String | 
let range = "range_example" // String |  (optional)

// One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.
AnalyticsAPI.analyticsLink(linkId: linkId, range: range) { (response, error) in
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
 **linkId** | **String** |  | 
 **range** | **String** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

