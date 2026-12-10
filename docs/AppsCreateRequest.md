# AppsCreateRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**slug** | **String** | Lowercase letters, numbers and single hyphens. Fixed once registered. | 
**name** | **String** |  | 
**tagline** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**homepageUrl** | **String** | https, on a public host. | 
**widgetUrl** | **String** | Framed on pages that connect the app. Omit for an API-only app. | [optional] 
**redirectUris** | **[String]** | Matched exactly. Public clients may also use http://127.0.0.1:&lt;port&gt; or com.example.app:/callback. | 
**category** | **String** |  | [optional] 
**scopes** | **[String]** | Catalogue scopes the app will ask creators for. | 
**isPublic** | **Bool** | No secret: mobile, desktop and CLI apps (PKCE and the device flow). Fixed once registered. | [optional] 
**acceptTerms** | **JSONValue** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


