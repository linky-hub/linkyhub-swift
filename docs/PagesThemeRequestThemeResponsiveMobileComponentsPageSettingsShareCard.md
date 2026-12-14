# PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsShareCard

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**layout** | **String** | Card layout. Default left (avatar beside the name). | [optional] 
**avatarShape** | **String** | Default circle. | [optional] 
**showAvatar** | **Bool** | Default true. | [optional] 
**showTagline** | **Bool** | Default true. | [optional] 
**tagline** | **String** | Line under the name. Default: first line of the bio. | [optional] 
**titleSize** | **Int** | Name size in px. Default 68. | [optional] 
**overlay** | **Double** | Darkening over the background, 0–1. Default 0. | [optional] 
**customImage** | **String** | An uploaded share image (Page.ogImageUrl): normalize re-renders it as a 1200×630 PNG so WhatsApp, LinkedIn and iMessage accept it; direct links the upload as is. Default normalize. | [optional] 
**imageFit** | **String** | normalize: crop to fill (cover) or fit inside on the page background (contain). Default cover. | [optional] 
**focalX** | **Int** | Horizontal focal point (%) kept when a picture is cropped to fill (uploaded share image, background, cover). Default 50. | [optional] 
**focalY** | **Int** | Vertical focal point (%). Default 50. | [optional] 
**template** | **String** | classic: avatar and name; cover: the background or avatar full bleed with the name over it; miniPage: a phone-style list of the first links; featured: the first product or link image beside the name. Default classic. | [optional] 
**buttons** | **Int** | Link pills drawn on the card (miniPage defaults to 3, others 0). | [optional] 
**taglineLines** | **Int** | Tagline lines before an ellipsis. Unset &#x3D; no limit. | [optional] 
**safeArea** | **Int** | Padding (px) around the content. Default 80. | [optional] 
**squareSafe** | **Bool** | Keep content inside the central 630×630 so square crops (WhatsApp, iMessage) show all of it. Default false. | [optional] 
**squareVariant** | **Bool** | Also link a 1200×1200 square image (first for the small X card). Default false. | [optional] 
**blockPages** | **String** | Share links per block (/{username}/s/{blockId}) with their own preview card. Default off. | [optional] 
**showPrice** | **Bool** | Block share cards show the product price. Default true. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


