# ProductsCreateRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**description** | **String** | Plain text; line breaks are kept. | [optional] 
**images** | [ProductsCreateRequestImagesInner] | The whole gallery, cover first. | [optional] 
**priceCents** | **Int** | In the smallest currency unit: 12.50 is 1250. | 
**compareAtCents** | **Int** | Shown struck through. Null clears it. | [optional] 
**currency** | **String** | ISO 4217. Defaults to USD. | [optional] 
**soldOut** | **Bool** |  | [optional] 
**allowCustomAmount** | **Bool** | Pay what you want: the buyer picks the amount. | [optional] 
**minimumCents** | **Int** | With allowCustomAmount: the lowest amount accepted. | [optional] 
**isPhysical** | **Bool** | Shipped goods: checkout collects a shipping address and the order waits for fulfilment. | [optional] 
**inventory** | **Int** | Units in stock; null for unlimited. | [optional] 
**pageId** | **String** | Defaults to the main page. | [optional] 
**variants** | [ProductsCreateRequestVariantsInner] |  | [optional] 
**externalId** | **String** | Your own id for it, unique per creator for your app. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


