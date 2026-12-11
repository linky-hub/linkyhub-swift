# DraftsSaveRequestBlocksInner

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | An existing block id to keep (with its clicks and product); omit for a new block. | [optional] 
**key** | **String** | Stable name from a page spec; unique per page. | [optional] 
**type** | **String** |  | 
**settings** | **JSONValue** |  | [optional] 
**style** | [**DraftsSaveRequestBlocksInnerStyle**](DraftsSaveRequestBlocksInnerStyle.md) |  | [optional] 
**hidden** | **Bool** |  | [optional] 
**locales** | **[String: JSONValue]** | By language: this block’s translation override (text, swapped media, list items, _hidden). Omitted keeps what the live page has. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


