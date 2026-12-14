# PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsCache

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cdn** | **Bool** | Let CDNs (yours or ours) cache this page when nothing on it varies per visitor. Default false. | [optional] 
**sMaxAge** | **Int** | Seconds a CDN may serve its copy. Default 300. | [optional] 
**staleWhileRevalidate** | **Int** | Seconds a CDN may serve a stale copy while it refetches. Default 3600. | [optional] 
**cloudflarePurge** | **Bool** | Purge your own Cloudflare zone (Integrations → Cloudflare) when the page changes. Default false. | [optional] 
**cloudflarePurgeMode** | **String** | files: every URL of the page (base, each language, ?lang&#x3D;), any plan. prefixes: also purge by path prefix (Cloudflare Enterprise). Default files. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


