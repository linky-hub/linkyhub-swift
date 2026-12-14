# PagesThemeRequestThemeMotion

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**level** | **String** | none turns every effect off; visitors who prefer reduced motion always get none. | [optional] 
**reveal** | [**PagesThemeRequestThemeMotionReveal**](PagesThemeRequestThemeMotionReveal.md) |  | [optional] 
**progressBar** | **Bool** | A thin bar at the top that fills as the visitor scrolls. | [optional] 
**progress** | [**PagesThemeRequestThemeMotionProgress**](PagesThemeRequestThemeMotionProgress.md) |  | [optional] 
**intro** | **String** | A skippable opening: the avatar (logo) or the display name, once per visit. | [optional] 
**introSkip** | **String** | The skip control: a themed pill button, a plain text link, or none (tapping anywhere or any key still skips). | [optional] 
**introSkipLabel** | **String** |  | [optional] 
**introSkipPosition** | **String** |  | [optional] 
**introDurationMs** | **Int** | How long the intro shows before fading out. | [optional] 
**introRepeat** | **String** | session: once per visit; always: on every page load. | [optional] 
**introStyle** | [**PagesThemeRequestThemeMotionIntroStyle**](PagesThemeRequestThemeMotionIntroStyle.md) |  | [optional] 
**cursor** | **String** | Desktop only; the system cursor stays usable. | [optional] 
**cursorEmoji** | **String** |  | [optional] 
**cursorStyle** | [**PagesThemeRequestThemeMotionCursorStyle**](PagesThemeRequestThemeMotionCursorStyle.md) |  | [optional] 
**cursorTrail** | **Bool** | Fading dots behind the pointer; full level only. | [optional] 
**trail** | [**PagesThemeRequestThemeMotionTrail**](PagesThemeRequestThemeMotionTrail.md) |  | [optional] 
**effects** | **Bool** | Global switch for effects (page defaults and every block style.effects); false turns them all off. | [optional] 
**effectsPreset** | **String** | A ready-made set of effects for the whole page (avatar, name, buttons, cards…). A block&#39;s own style.effects for a target wins there. | [optional] 
**effectsDefaults** | [**PagesThemeRequestThemeMotionEffectsDefaults**](PagesThemeRequestThemeMotionEffectsDefaults.md) |  | [optional] 
**effectsIntensity** | **Double** | Multiplies every effect&#39;s intensity; 0 turns them off. | [optional] 
**effectsSpeed** | **Double** | Speeds every effect up (2 &#x3D; twice as fast) or down (0.5 &#x3D; half speed). | [optional] 
**colorSchemeToggle** | **Bool** | Legacy: same as scheme.toggle.enabled. | [optional] 
**scheme** | [**PagesThemeRequestThemeMotionScheme**](PagesThemeRequestThemeMotionScheme.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


