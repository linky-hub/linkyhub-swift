# DraftsSaveRequestBlocksInnerStyle

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**textColor** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] 
**backgroundColor** | **String** | Fills the block wrapper. | [optional] 
**buttonColor** | **String** | Overrides the theme button colour inside this block. | [optional] 
**accentColor** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] 
**borderColor** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] 
**radius** | **Int** | Corner radius in px for this block: its wrapper, buttons and every surface in it (cards, tiles, chips, inputs, media). Overrides the theme corners. | [optional] 
**padding** | **Int** | Inner padding in px. | [optional] 
**spaceAbove** | **Int** | Space above this block in px (-32 to 160); replaces the theme gap between blocks there. Unset &#x3D; the theme gap. | [optional] 
**spaceBelow** | **Int** | Space below this block in px (-32 to 160); replaces the theme gap between blocks there. Unset &#x3D; the theme gap. | [optional] 
**fontFamily** | [**BlocksCreateRequestStyleFontFamily**](BlocksCreateRequestStyleFontFamily.md) |  | [optional] 
**align** | **String** | Content alignment; overrides the theme default (components.spacing.align). | [optional] 
**look** | [**BlocksCreateRequestStyleLook**](BlocksCreateRequestStyleLook.md) |  | [optional] 
**mediaLoad** | [**BlocksCreateRequestStyleMediaLoad**](BlocksCreateRequestStyleMediaLoad.md) |  | [optional] 
**surface** | [**BlocksUpdateRequestStyleSurface**](BlocksUpdateRequestStyleSurface.md) |  | [optional] 
**animation** | **String** |  | [optional] 
**animationOptions** | [**BlocksCreateRequestStyleAnimationOptions**](BlocksCreateRequestStyleAnimationOptions.md) |  | [optional] 
**reveal** | **String** | How this block enters with the page&#39;s reveal on scroll (theme motion.reveal); none opts it out. Absent &#x3D; the page&#39;s style. | [optional] 
**itemStagger** | **Int** | Items of this block (cards, stats, images…) enter one after another, this many ms apart (0 to 400), when the block appears. Off for reduced motion. Absent/0 &#x3D; together. | [optional] 
**effects** | [**BlocksCreateRequestStyleEffects**](BlocksCreateRequestStyleEffects.md) |  | [optional] 
**itemEffects** | [BlocksCreateRequestStyleItemEffectsInner] | Effects on one item only (the Nth link, card, image…): [{ item: 2, effects: [{ kind: \&quot;glow\&quot; }] }]. Wins over the item effects above. | [optional] 
**device** | **String** | Show the block only on this device (CSS, breakpoint 768px). Absent &#x3D; both. | [optional] 
**responsive** | [**BlocksCreateRequestStyleResponsive**](BlocksCreateRequestStyleResponsive.md) |  | [optional] 
**responsiveStyle** | [**BlocksCreateRequestStyleResponsiveStyle**](BlocksCreateRequestStyleResponsiveStyle.md) |  | [optional] 
**order** | [**BlocksCreateRequestStyleOrder**](BlocksCreateRequestStyleOrder.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


