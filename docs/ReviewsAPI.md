# ReviewsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**reviewsList**](ReviewsAPI.md#reviewslist) | **GET** /reviews | Buyer reviews, newest first (100 at most). approved&#x3D;false lists those waiting for moderation.
[**reviewsModerate**](ReviewsAPI.md#reviewsmoderate) | **POST** /reviews/{reviewId} | Approve (shown on the product) or hide a review; delete removes it.


# **reviewsList**
```swift
    open class func reviewsList(approved: Approved_reviewsList? = nil, productId: String? = nil, completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

Buyer reviews, newest first (100 at most). approved=false lists those waiting for moderation.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let approved = "approved_example" // String |  (optional)
let productId = "productId_example" // String |  (optional)

// Buyer reviews, newest first (100 at most). approved=false lists those waiting for moderation.
ReviewsAPI.reviewsList(approved: approved, productId: productId) { (response, error) in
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
 **approved** | **String** |  | [optional] 
 **productId** | **String** |  | [optional] 

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reviewsModerate**
```swift
    open class func reviewsModerate(reviewId: String, reviewsModerateRequest: ReviewsModerateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Approve (shown on the product) or hide a review; delete removes it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let reviewId = "reviewId_example" // String | 
let reviewsModerateRequest = reviews_moderate_request(action: "action_example") // ReviewsModerateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Approve (shown on the product) or hide a review; delete removes it.
ReviewsAPI.reviewsModerate(reviewId: reviewId, reviewsModerateRequest: reviewsModerateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **reviewId** | **String** |  | 
 **reviewsModerateRequest** | [**ReviewsModerateRequest**](ReviewsModerateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

