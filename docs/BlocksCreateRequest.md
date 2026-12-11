# BlocksCreateRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** | A block type, e.g. LINK, TEXT, PRODUCT. | 
**afterBlockId** | **String** |  | [optional] 
**settings** | **JSONValue** | Checked against the block type’s schema. | [optional] 
**style** | [**BlocksCreateRequestStyle**](BlocksCreateRequestStyle.md) |  | [optional] 
**dryRun** | **Bool** | Validate only: returns the settings as they would be saved, and creates nothing. | [optional] 
**allowEmpty** | **Bool** | Allow a block whose required content (e.g. SOCIAL items, GALLERY images) is empty. Off by default: such blocks render nothing. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


