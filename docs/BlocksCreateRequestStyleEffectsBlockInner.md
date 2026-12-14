# BlocksCreateRequestStyleEffectsBlockInner

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **String** |  | 
**trigger** | **String** | Default depends on the kind (spin: hover, float: loop, blurIn: inView, spark: click). Pointer-follow kinds (tilt3d, magnet, spotlight) always follow the pointer. | [optional] 
**duration** | **Int** | ms; default depends on the kind. | [optional] 
**delay** | **Int** | ms | [optional] 
**intensity** | **Double** | 1 is the default strength; for spin and flips it is the number of turns. | [optional] 
**easing** | **String** |  | [optional] 
**_repeat** | **Int** |  | [optional] 
**direction** | **String** | reverse spins counter-clockwise. | [optional] 
**color** | **String** | For glow, shine, beams, rings, sparks and text effects; default the theme accent. | [optional] 
**emoji** | **String** | emoji kind: what bursts out; default 🎉. | [optional] 
**separator** | **String** | rotatingWords: splits the text into the words that take turns; default ·. | [optional] 
**swap** | **String** | rotatingWords: how each word comes in; default fade. | [optional] 
**order** | **String** | rotatingWords: take turns in order or at random; default sequence. | [optional] 
**pauseOnHover** | **Bool** | rotatingWords: hold the current word while the pointer is over it; default false. | [optional] 
**locale** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


