# RegistrationsAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**registrationsAttendance**](RegistrationsAPI.md#registrationsattendance) | **PUT** /registrations/{registrationId}/attendance | Check someone in at the door, or undo it.


# **registrationsAttendance**
```swift
    open class func registrationsAttendance(registrationId: String, registrationsAttendanceRequest: RegistrationsAttendanceRequest, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Check someone in at the door, or undo it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let registrationId = "registrationId_example" // String | 
let registrationsAttendanceRequest = registrations_attendance_request(attended: false) // RegistrationsAttendanceRequest | 

// Check someone in at the door, or undo it.
RegistrationsAPI.registrationsAttendance(registrationId: registrationId, registrationsAttendanceRequest: registrationsAttendanceRequest) { (response, error) in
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
 **registrationId** | **String** |  | 
 **registrationsAttendanceRequest** | [**RegistrationsAttendanceRequest**](RegistrationsAttendanceRequest.md) |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

