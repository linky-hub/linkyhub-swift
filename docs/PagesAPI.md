# PagesAPI

All URIs are relative to *https://linkyhub.net/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**pagesApply**](PagesAPI.md#pagesapply) | **POST** /pages/{pageId}/apply | Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
[**pagesApplyTemplate**](PagesAPI.md#pagesapplytemplate) | **POST** /pages/{pageId}/template | Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.
[**pagesClickWebhookGet**](PagesAPI.md#pagesclickwebhookget) | **GET** /pages/{pageId}/click-webhook | The page’s outgoing click webhook: its URL, and the secret masked (null when none).
[**pagesClickWebhookRotate**](PagesAPI.md#pagesclickwebhookrotate) | **POST** /pages/{pageId}/click-webhook/rotate | Replace the click webhook’s secret; the new one is returned once and the old one stops working.
[**pagesClickWebhookSet**](PagesAPI.md#pagesclickwebhookset) | **PUT** /pages/{pageId}/click-webhook | Send link clicks on this page to your URL, batched (POST JSON {event:\&quot;link.clicked\&quot;, events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,&lt;base64 HMAC-SHA256 of id.timestamp.body&gt;; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256&#x3D;&lt;hex&gt; is deprecated. A new secret is returned in full once; null url removes the webhook.
[**pagesClickWebhookTest**](PagesAPI.md#pagesclickwebhooktest) | **POST** /pages/{pageId}/click-webhook/test | Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
[**pagesExport**](PagesAPI.md#pagesexport) | **GET** /pages/{pageId}/export | The live page as a spec. Blocks without a key are given one (&#x60;link-1&#x60;, …) and it is saved, so applying the export changes nothing.
[**pagesList**](PagesAPI.md#pageslist) | **GET** /pages | The creator’s pages and the blocks on each, in display order.
[**pagesLock**](PagesAPI.md#pageslock) | **PUT** /pages/{pageId}/lock | Password-protect a page. Omit password to change only the hint; null removes the lock.
[**pagesMain**](PagesAPI.md#pagesmain) | **GET** /page | The main page in editing order, with its blocks and links.
[**pagesMotion**](PagesAPI.md#pagesmotion) | **PUT** /pages/{pageId}/motion | Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
[**pagesPlan**](PagesAPI.md#pagesplan) | **POST** /pages/{pageId}/plan | What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
[**pagesPublish**](PagesAPI.md#pagespublish) | **POST** /pages/{pageId}/publish | Put a page on the public internet.
[**pagesRender**](PagesAPI.md#pagesrender) | **GET** /pages/{pageId}/render | The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
[**pagesResponsive**](PagesAPI.md#pagesresponsive) | **PUT** /pages/{pageId}/responsive | Theme per device (mobile &lt; 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
[**pagesSettings**](PagesAPI.md#pagessettings) | **GET** /pages/{pageId}/settings | A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
[**pagesTheme**](PagesAPI.md#pagestheme) | **PUT** /pages/{pageId}/theme | Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
[**pagesUnpublish**](PagesAPI.md#pagesunpublish) | **POST** /pages/{pageId}/unpublish | Take a page offline.
[**pagesUpdate**](PagesAPI.md#pagesupdate) | **PATCH** /pages/{pageId} | Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).


# **pagesApply**
```swift
    open class func pagesApply(pageId: String, pagesApplyRequest: PagesApplyRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesApplyRequest = pages_apply_request(spec: pages_apply_request_spec(username: "username_example", profile: pages_plan_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), theme: pages_plan_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", bodyWeight: "bodyWeight_example", nameWeight: "nameWeight_example", buttonWeight: "buttonWeight_example", nameCase: "nameCase_example", headingCase: "headingCase_example", textWrap: "textWrap_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example", weight: 123, style: "style_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: pages_theme_request_theme_motion_reveal(style: "style_example", distancePx: 123, durationMs: 123, easing: "easing_example", staggerMs: 123, thresholdPct: 123, once: false), progressBar: false, progress: pages_theme_request_theme_motion_progress(position: "position_example", thickness: 123, color: "color_example", gradientTo: "gradientTo_example", track: "track_example"), intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", introStyle: pages_theme_request_theme_motion_introStyle(background: "background_example", logoSize: 123, logoShape: "logoShape_example", nameSize: 123, entrance: "entrance_example", exit: "exit_example", exitMs: 123, tagline: "tagline_example"), cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorStyle: pages_theme_request_theme_motion_cursorStyle(size: 123, color: "color_example", borderWidth: 123, smoothing: 123, blendMode: "blendMode_example", hoverScale: 123), cursorTrail: false, trail: pages_theme_request_theme_motion_trail(size: 123, color: "color_example", count: 123, spacingMs: 123), effects: false, effectsPreset: "effectsPreset_example", effectsDefaults: pages_theme_request_theme_motion_effectsDefaults(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), effectsIntensity: 123, effectsSpeed: 123, colorSchemeToggle: false, scheme: pages_theme_request_theme_motion_scheme(_default: "_default_example", toggle: pages_theme_request_theme_motion_scheme_toggle(enabled: false, placement: "placement_example", style: "style_example", size: 123), remember: "remember_example")), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", headingLetterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(text: pages_theme_request_theme_responsive_mobile_components_text(dimming: "dimming_example", disabledOpacity: "disabledOpacity_example", dateFormat: "dateFormat_example"), inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example", fontSize: 123, hoverBorderColor: "hoverBorderColor_example", labelColor: "labelColor_example", labelSize: 123), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, linkPadding: "linkPadding_example", shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example", autoText: "autoText_example", hover: "hover_example", hoverAmount: 123, hoverBg: "hoverBg_example", hoverText: "hoverText_example", linkHover: "linkHover_example", feedbackStyle: "feedbackStyle_example", pressScale: 123, transitionMs: 123, transitionEase: "transitionEase_example", loadingStyle: "loadingStyle_example", fontSize: 123, gap: 123, secondaryBorderWidth: 123, ghostHoverTint: 123), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, focusStyle: "focusStyle_example", focusOnClick: "focusOnClick_example", selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), scrollers: pages_theme_request_theme_responsive_mobile_components_scrollers(scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(corners: "corners_example", roundness: 123, cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, outlineColor: "outlineColor_example", outlineStrength: "outlineStrength_example", tintBg: "tintBg_example", tintStrength: "tintStrength_example", floatShadow: "floatShadow_example", shadowColor: "shadowColor_example", shadowStrength: 123, scrimBg: "scrimBg_example", scrimText: "scrimText_example", mediaBg: "mediaBg_example", dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, lightboxBg: "lightboxBg_example", lightboxBlur: 123, modalBg: "modalBg_example", modalText: "modalText_example", modalRadius: 123, modalAnimation: "modalAnimation_example", modalMs: 123, toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, toastPosition: "toastPosition_example", toastOffset: 123, toastDurationMs: 123, toastErrorBg: "toastErrorBg_example", toastErrorText: "toastErrorText_example", skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123, skeletonStyle: "skeletonStyle_example", skeletonMs: 123, cardHover: "cardHover_example"), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, arrowSize: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, handleBg: "handleBg_example", handleText: "handleText_example", liveBg: "liveBg_example", liveText: "liveText_example", deviceFrame: "deviceFrame_example", playButtonSize: "playButtonSize_example", playButtonShape: "playButtonShape_example", avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), commerce: pages_theme_request_theme_responsive_mobile_components_commerce(moneyLocale: "moneyLocale_example", moneyDisplay: "moneyDisplay_example", moneyDecimals: "moneyDecimals_example", chipSelected: "chipSelected_example", stepperShape: "stepperShape_example", weekStart: "weekStart_example", clock: "clock_example", orderTheme: "orderTheme_example"), sheet: pages_theme_request_theme_responsive_mobile_components_sheet(position: "position_example", maxWidth: 123, padding: 123, closeOnBackdrop: "closeOnBackdrop_example", swipeToClose: "swipeToClose_example", closeIcon: "closeIcon_example", closeStyle: "closeStyle_example", titleSize: "titleSize_example", showHandle: "showHandle_example"), behaviour: pages_theme_request_theme_responsive_mobile_components_behaviour(smoothScroll: "smoothScroll_example", anchorOffset: 123, scrollSnap: "scrollSnap_example", snapAlign: "snapAlign_example", accordionExclusive: "accordionExclusive_example", inAppBrowserEscape: "inAppBrowserEscape_example"), overlay: pages_theme_request_theme_responsive_mobile_components_overlay(popupWidth: "popupWidth_example", entranceMs: "entranceMs_example"), disclosure: pages_theme_request_theme_responsive_mobile_components_disclosure(openAnimation: "openAnimation_example", openMs: 123), motion: pages_theme_request_theme_responsive_mobile_components_motion(uiEase: "uiEase_example", uiSpeed: 123), feedback: pages_theme_request_theme_responsive_mobile_components_feedback(successColor: "successColor_example", style: "style_example", showIcon: "showIcon_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example", pagePaddingX: 123, pagePaddingTop: 123, pagePaddingBottom: 123, contentAlignV: "contentAlignV_example", bottomZoneGap: 123, bottomZoneItemGap: 123, cornerInset: 123, cornerGap: 123, cornerAnchor: "cornerAnchor_example"), jumpNav: pages_theme_request_theme_responsive_mobile_components_jumpNav(minSections: "minSections_example", style: "style_example", sticky: "sticky_example", activeHighlight: "activeHighlight_example", overflowMobile: "overflowMobile_example", overflowDesktop: "overflowDesktop_example", align: "align_example", stickyOffset: 123, stickyBackground: "stickyBackground_example"), look: pages_theme_request_theme_responsive_mobile_components_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), media: pages_theme_request_theme_responsive_mobile_components_media(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), labels: pages_theme_request_theme_responsive_mobile_components_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), pageSettings: pages_theme_request_theme_responsive_mobile_components_pageSettings(consent: pages_theme_request_theme_responsive_mobile_components_pageSettings_consent(mode: "mode_example", regions: "regions_example", rememberDays: 123, position: "position_example", style: "style_example", showReject: false, googleConsentMode: false, granular: false, provider: "provider_example", respectGpc: false, gpcScope: "gpcScope_example", euMode: "euMode_example", usMode: "usMode_example", otherMode: "otherMode_example", reopenLink: "reopenLink_example", doNotSellLink: false, clientGeo: false, cmpTimeoutMs: 123, lucidaMode: "lucidaMode_example", reloadOnWithdraw: false, records: false, recordRetentionMonths: 123, googleMode: "googleMode_example", googleUrlPassthrough: false, googleAdsDataRedaction: false, googleWaitForUpdate: 123, googleRegionDefaults: false), pixelEvents: pages_theme_request_theme_responsive_mobile_components_pageSettings_pixelEvents(pageView: false, linkClick: false, linkClickEvent: "linkClickEvent_example", emailSignup: false, checkout: false, purchase: false, serverSide: false), shareCard: pages_theme_request_theme_responsive_mobile_components_pageSettings_shareCard(layout: "layout_example", avatarShape: "avatarShape_example", showAvatar: false, showTagline: false, tagline: "tagline_example", titleSize: 123, overlay: 123, customImage: "customImage_example", imageFit: "imageFit_example", focalX: 123, focalY: 123, template: "template_example", buttons: 123, taglineLines: 123, safeArea: 123, squareSafe: false, squareVariant: false, blockPages: "blockPages_example", showPrice: false), seo: pages_theme_request_theme_responsive_mobile_components_pageSettings_seo(index: false, follow: false, noarchive: false, noimageindex: false, ogType: "ogType_example", twitterCard: "twitterCard_example", twitterHandle: "twitterHandle_example", ogImageAlt: "ogImageAlt_example", siteName: "siteName_example", twitterSite: "twitterSite_example", lockedPreview: "lockedPreview_example", shareImageHost: "shareImageHost_example", schemaType: "schemaType_example", schemaSameAs: "schemaSameAs_example", schemaBlocks: false, includeInSitemap: false, verifyGoogle: "verifyGoogle_example", verifyBing: "verifyBing_example", verifyPinterest: "verifyPinterest_example", verifyYandex: "verifyYandex_example", verifyFacebook: "verifyFacebook_example", titleSuffix: "titleSuffix_example", descriptionMaxLength: 123, ogLocale: false, canonical: "canonical_example", canonicalUrl: "canonicalUrl_example", siteRecheckDays: 123, aiCrawlers: "aiCrawlers_example", llmsTxt: false, indexNow: false, renameRedirectDays: 123, preloadHero: false, listInSitemap: false, sitemapPriority: 123, focusKeyword: "focusKeyword_example", checklist: false, publishWarnings: false, previewTargets: "previewTargets_example", structuredData: false), posts: pages_theme_request_theme_responsive_mobile_components_pageSettings_posts(enabled: false, rss: false, perPage: 123), ai: pages_theme_request_theme_responsive_mobile_components_pageSettings_ai(autoAlt: false, autoAltOverwrite: false, seoSuggest: false), unpublished: pages_theme_request_theme_responsive_mobile_components_pageSettings_unpublished(mode: "mode_example", launchAt: Date(), redirectUrl: "redirectUrl_example", collectEmails: false), languageSwitcher: pages_theme_request_theme_responsive_mobile_components_pageSettings_languageSwitcher(position: "position_example", style: "style_example", align: "align_example", label: "label_example", autoDetect: "autoDetect_example"), pageNav: pages_theme_request_theme_responsive_mobile_components_pageSettings_pageNav(enabled: false, position: "position_example", style: "style_example", align: "align_example", showInNav: false, label: "label_example"), footer: pages_theme_request_theme_responsive_mobile_components_pageSettings_footer(align: "align_example", spacing: 123, opacity: 123, links: [pages_theme_request_theme_responsive_mobile_components_pageSettings_footer_links_inner(label: "label_example", url: "url_example")]), redirects: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects(rules: [pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner(from: "from_example", to: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner_to(), status: "TODO")]), favicon: pages_theme_request_theme_responsive_mobile_components_pageSettings_favicon(source: "source_example", url: "url_example", emoji: "emoji_example", shape: "shape_example", background: "background_example", appleBackground: "appleBackground_example", applePadding: 123, fallback: "fallback_example"), notFound: pages_theme_request_theme_responsive_mobile_components_pageSettings_notFound(mode: "mode_example", linkUrl: "linkUrl_example", showCode: false), accessibility: pages_theme_request_theme_responsive_mobile_components_pageSettings_accessibility(reducedMotion: "reducedMotion_example", showMotionToggle: false), domain: pages_theme_request_theme_responsive_mobile_components_pageSettings_domain(redirectPlatformUrl: false, wwwPreference: "wwwPreference_example"), browserChrome: pages_theme_request_theme_responsive_mobile_components_pageSettings_browserChrome(themeColor: "themeColor_example", custom: "custom_example", darkThemeColor: "darkThemeColor_example", appleStatusBar: "appleStatusBar_example"), emptyState: pages_theme_request_theme_responsive_mobile_components_pageSettings_emptyState(show: false), preview: pages_theme_request_theme_responsive_mobile_components_pageSettings_preview(banner: "banner_example", note: "note_example"), pwa: pages_theme_request_theme_responsive_mobile_components_pageSettings_pwa(enabled: false, display: "display_example", shortName: "shortName_example", maskablePadding: 123), analytics: pages_theme_request_theme_responsive_mobile_components_pageSettings_analytics(linkDetailRange: "linkDetailRange_example", campaigns: false, geo: "geo_example", funnel: false, digest: "digest_example", digestRecipients: "digestRecipients_example", digestTopLinks: false, digestCountries: false), revisions: pages_theme_request_theme_responsive_mobile_components_pageSettings_revisions(retentionCount: 123, autoSnapshotOnPublish: false), automations: pages_theme_request_theme_responsive_mobile_components_pageSettings_automations(welcomeEmail: false, welcomeSubject: "welcomeSubject_example", welcomeBody: "welcomeBody_example", abandonedCheckout: false, abandonedDelayMinutes: 123, abandonedSubject: "abandonedSubject_example", abandonedBody: "abandonedBody_example"), cache: pages_theme_request_theme_responsive_mobile_components_pageSettings_cache(cdn: false, sMaxAge: 123, staleWhileRevalidate: 123, cloudflarePurge: false, cloudflarePurgeMode: "cloudflarePurgeMode_example"), csp: pages_theme_request_theme_responsive_mobile_components_pageSettings_csp(nonce: false)))), desktop: nil), components: pages_theme_request_theme_components(text: nil, inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, scrollers: nil, surfaces: nil, widgets: nil, commerce: nil, sheet: nil, behaviour: nil, overlay: nil, disclosure: nil, motion: nil, feedback: nil, spacing: nil, jumpNav: nil, look: nil, media: nil, labels: nil, pageSettings: nil)), seo: pages_plan_request_seo(title: "title_example", description: "description_example", image: "image_example"), hideBranding: false, site: "site_example", linkSettings: pages_plan_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"], defaultGate: "defaultGate_example", attributionDays: 123), blocks: [pages_plan_request_blocks_inner(key: "key_example", type: "type_example", settings: 123, style: pages_plan_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_update_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_update_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [nil], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123)), visible: false, responsive: pages_plan_request_blocks_inner_responsive(mobile: 123, desktop: 123), translations: "TODO")]), prune: false, pruneFields: false, allowEmpty: false, draft: false, publish: false) // PagesApplyRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
PagesAPI.pagesApply(pageId: pageId, pagesApplyRequest: pagesApplyRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesApplyRequest** | [**PagesApplyRequest**](PagesApplyRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesApplyTemplate**
```swift
    open class func pagesApplyTemplate(pageId: String, pagesApplyTemplateRequest: PagesApplyTemplateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesApplyTemplateRequest = pages_applyTemplate_request(templateId: "templateId_example", mode: "mode_example") // PagesApplyTemplateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.
PagesAPI.pagesApplyTemplate(pageId: pageId, pagesApplyTemplateRequest: pagesApplyTemplateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesApplyTemplateRequest** | [**PagesApplyTemplateRequest**](PagesApplyTemplateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookGet**
```swift
    open class func pagesClickWebhookGet(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page’s outgoing click webhook: its URL, and the secret masked (null when none).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// The page’s outgoing click webhook: its URL, and the secret masked (null when none).
PagesAPI.pagesClickWebhookGet(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookRotate**
```swift
    open class func pagesClickWebhookRotate(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace the click webhook’s secret; the new one is returned once and the old one stops working.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace the click webhook’s secret; the new one is returned once and the old one stops working.
PagesAPI.pagesClickWebhookRotate(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookSet**
```swift
    open class func pagesClickWebhookSet(pageId: String, pagesClickWebhookSetRequest: PagesClickWebhookSetRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,<base64 HMAC-SHA256 of id.timestamp.body>; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256=<hex> is deprecated. A new secret is returned in full once; null url removes the webhook.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesClickWebhookSetRequest = pages_clickWebhook_set_request(url: "url_example", secret: "secret_example") // PagesClickWebhookSetRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,<base64 HMAC-SHA256 of id.timestamp.body>; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256=<hex> is deprecated. A new secret is returned in full once; null url removes the webhook.
PagesAPI.pagesClickWebhookSet(pageId: pageId, pagesClickWebhookSetRequest: pagesClickWebhookSetRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesClickWebhookSetRequest** | [**PagesClickWebhookSetRequest**](PagesClickWebhookSetRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesClickWebhookTest**
```swift
    open class func pagesClickWebhookTest(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
PagesAPI.pagesClickWebhookTest(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesExport**
```swift
    open class func pagesExport(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.
PagesAPI.pagesExport(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesList**
```swift
    open class func pagesList(completion: @escaping (_ data: PagesList200Response?, _ error: Error?) -> Void)
```

The creator’s pages and the blocks on each, in display order.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The creator’s pages and the blocks on each, in display order.
PagesAPI.pagesList() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesLock**
```swift
    open class func pagesLock(pageId: String, pagesLockRequest: PagesLockRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Password-protect a page. Omit password to change only the hint; null removes the lock.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesLockRequest = pages_lock_request(password: "password_example", hint: "hint_example") // PagesLockRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Password-protect a page. Omit password to change only the hint; null removes the lock.
PagesAPI.pagesLock(pageId: pageId, pagesLockRequest: pagesLockRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesLockRequest** | [**PagesLockRequest**](PagesLockRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesMain**
```swift
    open class func pagesMain(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The main page in editing order, with its blocks and links.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub


// The main page in editing order, with its blocks and links.
PagesAPI.pagesMain() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesMotion**
```swift
    open class func pagesMotion(pageId: String, pagesMotionRequest: PagesMotionRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesMotionRequest = pages_motion_request(motion: pages_theme_request_theme_motion(level: "level_example", reveal: pages_theme_request_theme_motion_reveal(style: "style_example", distancePx: 123, durationMs: 123, easing: "easing_example", staggerMs: 123, thresholdPct: 123, once: false), progressBar: false, progress: pages_theme_request_theme_motion_progress(position: "position_example", thickness: 123, color: "color_example", gradientTo: "gradientTo_example", track: "track_example"), intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", introStyle: pages_theme_request_theme_motion_introStyle(background: "background_example", logoSize: 123, logoShape: "logoShape_example", nameSize: 123, entrance: "entrance_example", exit: "exit_example", exitMs: 123, tagline: "tagline_example"), cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorStyle: pages_theme_request_theme_motion_cursorStyle(size: 123, color: "color_example", borderWidth: 123, smoothing: 123, blendMode: "blendMode_example", hoverScale: 123), cursorTrail: false, trail: pages_theme_request_theme_motion_trail(size: 123, color: "color_example", count: 123, spacingMs: 123), effects: false, effectsPreset: "effectsPreset_example", effectsDefaults: pages_theme_request_theme_motion_effectsDefaults(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), effectsIntensity: 123, effectsSpeed: 123, colorSchemeToggle: false, scheme: pages_theme_request_theme_motion_scheme(_default: "_default_example", toggle: pages_theme_request_theme_motion_scheme_toggle(enabled: false, placement: "placement_example", style: "style_example", size: 123), remember: "remember_example"))) // PagesMotionRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
PagesAPI.pagesMotion(pageId: pageId, pagesMotionRequest: pagesMotionRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesMotionRequest** | [**PagesMotionRequest**](PagesMotionRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesPlan**
```swift
    open class func pagesPlan(pageId: String, pagesPlanRequest: PagesPlanRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesPlanRequest = pages_plan_request(username: "username_example", profile: pages_plan_request_profile(displayName: "displayName_example", bio: "bio_example", avatar: "avatar_example", socials: "TODO"), theme: pages_plan_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", bodyWeight: "bodyWeight_example", nameWeight: "nameWeight_example", buttonWeight: "buttonWeight_example", nameCase: "nameCase_example", headingCase: "headingCase_example", textWrap: "textWrap_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example", weight: 123, style: "style_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: pages_theme_request_theme_motion_reveal(style: "style_example", distancePx: 123, durationMs: 123, easing: "easing_example", staggerMs: 123, thresholdPct: 123, once: false), progressBar: false, progress: pages_theme_request_theme_motion_progress(position: "position_example", thickness: 123, color: "color_example", gradientTo: "gradientTo_example", track: "track_example"), intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", introStyle: pages_theme_request_theme_motion_introStyle(background: "background_example", logoSize: 123, logoShape: "logoShape_example", nameSize: 123, entrance: "entrance_example", exit: "exit_example", exitMs: 123, tagline: "tagline_example"), cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorStyle: pages_theme_request_theme_motion_cursorStyle(size: 123, color: "color_example", borderWidth: 123, smoothing: 123, blendMode: "blendMode_example", hoverScale: 123), cursorTrail: false, trail: pages_theme_request_theme_motion_trail(size: 123, color: "color_example", count: 123, spacingMs: 123), effects: false, effectsPreset: "effectsPreset_example", effectsDefaults: pages_theme_request_theme_motion_effectsDefaults(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), effectsIntensity: 123, effectsSpeed: 123, colorSchemeToggle: false, scheme: pages_theme_request_theme_motion_scheme(_default: "_default_example", toggle: pages_theme_request_theme_motion_scheme_toggle(enabled: false, placement: "placement_example", style: "style_example", size: 123), remember: "remember_example")), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", headingLetterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(text: pages_theme_request_theme_responsive_mobile_components_text(dimming: "dimming_example", disabledOpacity: "disabledOpacity_example", dateFormat: "dateFormat_example"), inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example", fontSize: 123, hoverBorderColor: "hoverBorderColor_example", labelColor: "labelColor_example", labelSize: 123), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, linkPadding: "linkPadding_example", shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example", autoText: "autoText_example", hover: "hover_example", hoverAmount: 123, hoverBg: "hoverBg_example", hoverText: "hoverText_example", linkHover: "linkHover_example", feedbackStyle: "feedbackStyle_example", pressScale: 123, transitionMs: 123, transitionEase: "transitionEase_example", loadingStyle: "loadingStyle_example", fontSize: 123, gap: 123, secondaryBorderWidth: 123, ghostHoverTint: 123), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, focusStyle: "focusStyle_example", focusOnClick: "focusOnClick_example", selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), scrollers: pages_theme_request_theme_responsive_mobile_components_scrollers(scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(corners: "corners_example", roundness: 123, cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, outlineColor: "outlineColor_example", outlineStrength: "outlineStrength_example", tintBg: "tintBg_example", tintStrength: "tintStrength_example", floatShadow: "floatShadow_example", shadowColor: "shadowColor_example", shadowStrength: 123, scrimBg: "scrimBg_example", scrimText: "scrimText_example", mediaBg: "mediaBg_example", dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, lightboxBg: "lightboxBg_example", lightboxBlur: 123, modalBg: "modalBg_example", modalText: "modalText_example", modalRadius: 123, modalAnimation: "modalAnimation_example", modalMs: 123, toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, toastPosition: "toastPosition_example", toastOffset: 123, toastDurationMs: 123, toastErrorBg: "toastErrorBg_example", toastErrorText: "toastErrorText_example", skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123, skeletonStyle: "skeletonStyle_example", skeletonMs: 123, cardHover: "cardHover_example"), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, arrowSize: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, handleBg: "handleBg_example", handleText: "handleText_example", liveBg: "liveBg_example", liveText: "liveText_example", deviceFrame: "deviceFrame_example", playButtonSize: "playButtonSize_example", playButtonShape: "playButtonShape_example", avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), commerce: pages_theme_request_theme_responsive_mobile_components_commerce(moneyLocale: "moneyLocale_example", moneyDisplay: "moneyDisplay_example", moneyDecimals: "moneyDecimals_example", chipSelected: "chipSelected_example", stepperShape: "stepperShape_example", weekStart: "weekStart_example", clock: "clock_example", orderTheme: "orderTheme_example"), sheet: pages_theme_request_theme_responsive_mobile_components_sheet(position: "position_example", maxWidth: 123, padding: 123, closeOnBackdrop: "closeOnBackdrop_example", swipeToClose: "swipeToClose_example", closeIcon: "closeIcon_example", closeStyle: "closeStyle_example", titleSize: "titleSize_example", showHandle: "showHandle_example"), behaviour: pages_theme_request_theme_responsive_mobile_components_behaviour(smoothScroll: "smoothScroll_example", anchorOffset: 123, scrollSnap: "scrollSnap_example", snapAlign: "snapAlign_example", accordionExclusive: "accordionExclusive_example", inAppBrowserEscape: "inAppBrowserEscape_example"), overlay: pages_theme_request_theme_responsive_mobile_components_overlay(popupWidth: "popupWidth_example", entranceMs: "entranceMs_example"), disclosure: pages_theme_request_theme_responsive_mobile_components_disclosure(openAnimation: "openAnimation_example", openMs: 123), motion: pages_theme_request_theme_responsive_mobile_components_motion(uiEase: "uiEase_example", uiSpeed: 123), feedback: pages_theme_request_theme_responsive_mobile_components_feedback(successColor: "successColor_example", style: "style_example", showIcon: "showIcon_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example", pagePaddingX: 123, pagePaddingTop: 123, pagePaddingBottom: 123, contentAlignV: "contentAlignV_example", bottomZoneGap: 123, bottomZoneItemGap: 123, cornerInset: 123, cornerGap: 123, cornerAnchor: "cornerAnchor_example"), jumpNav: pages_theme_request_theme_responsive_mobile_components_jumpNav(minSections: "minSections_example", style: "style_example", sticky: "sticky_example", activeHighlight: "activeHighlight_example", overflowMobile: "overflowMobile_example", overflowDesktop: "overflowDesktop_example", align: "align_example", stickyOffset: 123, stickyBackground: "stickyBackground_example"), look: pages_theme_request_theme_responsive_mobile_components_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), media: pages_theme_request_theme_responsive_mobile_components_media(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), labels: pages_theme_request_theme_responsive_mobile_components_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), pageSettings: pages_theme_request_theme_responsive_mobile_components_pageSettings(consent: pages_theme_request_theme_responsive_mobile_components_pageSettings_consent(mode: "mode_example", regions: "regions_example", rememberDays: 123, position: "position_example", style: "style_example", showReject: false, googleConsentMode: false, granular: false, provider: "provider_example", respectGpc: false, gpcScope: "gpcScope_example", euMode: "euMode_example", usMode: "usMode_example", otherMode: "otherMode_example", reopenLink: "reopenLink_example", doNotSellLink: false, clientGeo: false, cmpTimeoutMs: 123, lucidaMode: "lucidaMode_example", reloadOnWithdraw: false, records: false, recordRetentionMonths: 123, googleMode: "googleMode_example", googleUrlPassthrough: false, googleAdsDataRedaction: false, googleWaitForUpdate: 123, googleRegionDefaults: false), pixelEvents: pages_theme_request_theme_responsive_mobile_components_pageSettings_pixelEvents(pageView: false, linkClick: false, linkClickEvent: "linkClickEvent_example", emailSignup: false, checkout: false, purchase: false, serverSide: false), shareCard: pages_theme_request_theme_responsive_mobile_components_pageSettings_shareCard(layout: "layout_example", avatarShape: "avatarShape_example", showAvatar: false, showTagline: false, tagline: "tagline_example", titleSize: 123, overlay: 123, customImage: "customImage_example", imageFit: "imageFit_example", focalX: 123, focalY: 123, template: "template_example", buttons: 123, taglineLines: 123, safeArea: 123, squareSafe: false, squareVariant: false, blockPages: "blockPages_example", showPrice: false), seo: pages_theme_request_theme_responsive_mobile_components_pageSettings_seo(index: false, follow: false, noarchive: false, noimageindex: false, ogType: "ogType_example", twitterCard: "twitterCard_example", twitterHandle: "twitterHandle_example", ogImageAlt: "ogImageAlt_example", siteName: "siteName_example", twitterSite: "twitterSite_example", lockedPreview: "lockedPreview_example", shareImageHost: "shareImageHost_example", schemaType: "schemaType_example", schemaSameAs: "schemaSameAs_example", schemaBlocks: false, includeInSitemap: false, verifyGoogle: "verifyGoogle_example", verifyBing: "verifyBing_example", verifyPinterest: "verifyPinterest_example", verifyYandex: "verifyYandex_example", verifyFacebook: "verifyFacebook_example", titleSuffix: "titleSuffix_example", descriptionMaxLength: 123, ogLocale: false, canonical: "canonical_example", canonicalUrl: "canonicalUrl_example", siteRecheckDays: 123, aiCrawlers: "aiCrawlers_example", llmsTxt: false, indexNow: false, renameRedirectDays: 123, preloadHero: false, listInSitemap: false, sitemapPriority: 123, focusKeyword: "focusKeyword_example", checklist: false, publishWarnings: false, previewTargets: "previewTargets_example", structuredData: false), posts: pages_theme_request_theme_responsive_mobile_components_pageSettings_posts(enabled: false, rss: false, perPage: 123), ai: pages_theme_request_theme_responsive_mobile_components_pageSettings_ai(autoAlt: false, autoAltOverwrite: false, seoSuggest: false), unpublished: pages_theme_request_theme_responsive_mobile_components_pageSettings_unpublished(mode: "mode_example", launchAt: Date(), redirectUrl: "redirectUrl_example", collectEmails: false), languageSwitcher: pages_theme_request_theme_responsive_mobile_components_pageSettings_languageSwitcher(position: "position_example", style: "style_example", align: "align_example", label: "label_example", autoDetect: "autoDetect_example"), pageNav: pages_theme_request_theme_responsive_mobile_components_pageSettings_pageNav(enabled: false, position: "position_example", style: "style_example", align: "align_example", showInNav: false, label: "label_example"), footer: pages_theme_request_theme_responsive_mobile_components_pageSettings_footer(align: "align_example", spacing: 123, opacity: 123, links: [pages_theme_request_theme_responsive_mobile_components_pageSettings_footer_links_inner(label: "label_example", url: "url_example")]), redirects: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects(rules: [pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner(from: "from_example", to: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner_to(), status: "TODO")]), favicon: pages_theme_request_theme_responsive_mobile_components_pageSettings_favicon(source: "source_example", url: "url_example", emoji: "emoji_example", shape: "shape_example", background: "background_example", appleBackground: "appleBackground_example", applePadding: 123, fallback: "fallback_example"), notFound: pages_theme_request_theme_responsive_mobile_components_pageSettings_notFound(mode: "mode_example", linkUrl: "linkUrl_example", showCode: false), accessibility: pages_theme_request_theme_responsive_mobile_components_pageSettings_accessibility(reducedMotion: "reducedMotion_example", showMotionToggle: false), domain: pages_theme_request_theme_responsive_mobile_components_pageSettings_domain(redirectPlatformUrl: false, wwwPreference: "wwwPreference_example"), browserChrome: pages_theme_request_theme_responsive_mobile_components_pageSettings_browserChrome(themeColor: "themeColor_example", custom: "custom_example", darkThemeColor: "darkThemeColor_example", appleStatusBar: "appleStatusBar_example"), emptyState: pages_theme_request_theme_responsive_mobile_components_pageSettings_emptyState(show: false), preview: pages_theme_request_theme_responsive_mobile_components_pageSettings_preview(banner: "banner_example", note: "note_example"), pwa: pages_theme_request_theme_responsive_mobile_components_pageSettings_pwa(enabled: false, display: "display_example", shortName: "shortName_example", maskablePadding: 123), analytics: pages_theme_request_theme_responsive_mobile_components_pageSettings_analytics(linkDetailRange: "linkDetailRange_example", campaigns: false, geo: "geo_example", funnel: false, digest: "digest_example", digestRecipients: "digestRecipients_example", digestTopLinks: false, digestCountries: false), revisions: pages_theme_request_theme_responsive_mobile_components_pageSettings_revisions(retentionCount: 123, autoSnapshotOnPublish: false), automations: pages_theme_request_theme_responsive_mobile_components_pageSettings_automations(welcomeEmail: false, welcomeSubject: "welcomeSubject_example", welcomeBody: "welcomeBody_example", abandonedCheckout: false, abandonedDelayMinutes: 123, abandonedSubject: "abandonedSubject_example", abandonedBody: "abandonedBody_example"), cache: pages_theme_request_theme_responsive_mobile_components_pageSettings_cache(cdn: false, sMaxAge: 123, staleWhileRevalidate: 123, cloudflarePurge: false, cloudflarePurgeMode: "cloudflarePurgeMode_example"), csp: pages_theme_request_theme_responsive_mobile_components_pageSettings_csp(nonce: false)))), desktop: nil), components: pages_theme_request_theme_components(text: nil, inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, scrollers: nil, surfaces: nil, widgets: nil, commerce: nil, sheet: nil, behaviour: nil, overlay: nil, disclosure: nil, motion: nil, feedback: nil, spacing: nil, jumpNav: nil, look: nil, media: nil, labels: nil, pageSettings: nil)), seo: pages_plan_request_seo(title: "title_example", description: "description_example", image: "image_example"), hideBranding: false, site: "site_example", linkSettings: pages_plan_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"], defaultGate: "defaultGate_example", attributionDays: 123), blocks: [pages_plan_request_blocks_inner(key: "key_example", type: "type_example", settings: 123, style: pages_plan_request_blocks_inner_style(textColor: "textColor_example", backgroundColor: "backgroundColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", borderColor: "borderColor_example", radius: 123, padding: 123, spaceAbove: 123, spaceBelow: 123, fontFamily: blocks_create_request_style_fontFamily(), align: "align_example", look: blocks_create_request_style_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), mediaLoad: blocks_create_request_style_mediaLoad(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), surface: blocks_update_request_style_surface(preset: "preset_example", fill: "fill_example", color: "color_example", gradient: blocks_create_request_style_surface_gradient(type: "type_example", angle: 123, stops: [blocks_create_request_style_surface_gradient_stops_inner(color: "color_example", position: 123)]), image: blocks_create_request_style_surface_image(url: "url_example", fit: "fit_example", position: "position_example", overlay: "overlay_example", overlayOpacity: 123), glass: blocks_create_request_style_surface_glass(blur: 123, tint: "tint_example", saturation: 123), tint: blocks_create_request_style_surface_tint(from: "from_example", strength: 123), border: blocks_update_request_style_surface_border(width: 123, style: "style_example", color: "color_example", gradient: ["gradient_example"], gradientMask: false), shadow: blocks_create_request_style_surface_shadow(preset: "preset_example", color: "color_example", x: 123, y: 123), padding: "padding_example", radius: 123, text: "text_example", hover: "hover_example", hoverMs: 123, accent: "accent_example"), animation: "animation_example", animationOptions: blocks_create_request_style_animationOptions(durationMs: 123, delayMs: 123, _repeat: 123, intensity: 123), reveal: "reveal_example", itemStagger: 123, effects: blocks_create_request_style_effects(block: [nil], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), itemEffects: [blocks_create_request_style_itemEffects_inner(item: 123, effects: [nil])], device: "device_example", responsive: blocks_create_request_style_responsive(mobile: 123, desktop: 123), responsiveStyle: blocks_create_request_style_responsiveStyle(mobile: blocks_create_request_style_responsiveStyle_mobile(padding: 123, align: "align_example", radius: 123, spaceAbove: 123, spaceBelow: 123, textColor: "textColor_example", backgroundColor: "backgroundColor_example"), desktop: nil), order: blocks_create_request_style_order(mobile: 123, desktop: 123)), visible: false, responsive: pages_plan_request_blocks_inner_responsive(mobile: 123, desktop: 123), translations: "TODO")], prune: false, pruneFields: false, allowEmpty: false, draft: false) // PagesPlanRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
PagesAPI.pagesPlan(pageId: pageId, pagesPlanRequest: pagesPlanRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesPlanRequest** | [**PagesPlanRequest**](PagesPlanRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesPublish**
```swift
    open class func pagesPublish(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Put a page on the public internet.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Put a page on the public internet.
PagesAPI.pagesPublish(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesRender**
```swift
    open class func pagesRender(pageId: String, draft: Bool? = nil, width: Int? = nil, height: Int? = nil, scheme: Scheme_pagesRender? = nil, format: Format_pagesRender? = nil, freeze: Bool? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let draft = true // Bool |  (optional)
let width = 987 // Int |  (optional)
let height = 987 // Int |  (optional)
let scheme = "scheme_example" // String |  (optional)
let format = "format_example" // String |  (optional)
let freeze = true // Bool |  (optional)

// The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
PagesAPI.pagesRender(pageId: pageId, draft: draft, width: width, height: height, scheme: scheme, format: format, freeze: freeze) { (response, error) in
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
 **pageId** | **String** |  | 
 **draft** | **Bool** |  | [optional] 
 **width** | **Int** |  | [optional] 
 **height** | **Int** |  | [optional] 
 **scheme** | **String** |  | [optional] 
 **format** | **String** |  | [optional] 
 **freeze** | **Bool** |  | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesResponsive**
```swift
    open class func pagesResponsive(pageId: String, pagesResponsiveRequest: PagesResponsiveRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesResponsiveRequest = pages_responsive_request(responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", headingLetterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(text: pages_theme_request_theme_responsive_mobile_components_text(dimming: "dimming_example", disabledOpacity: "disabledOpacity_example", dateFormat: "dateFormat_example"), inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example", fontSize: 123, hoverBorderColor: "hoverBorderColor_example", labelColor: "labelColor_example", labelSize: 123), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, linkPadding: "linkPadding_example", shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example", autoText: "autoText_example", hover: "hover_example", hoverAmount: 123, hoverBg: "hoverBg_example", hoverText: "hoverText_example", linkHover: "linkHover_example", feedbackStyle: "feedbackStyle_example", pressScale: 123, transitionMs: 123, transitionEase: "transitionEase_example", loadingStyle: "loadingStyle_example", fontSize: 123, gap: 123, secondaryBorderWidth: 123, ghostHoverTint: 123), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, focusStyle: "focusStyle_example", focusOnClick: "focusOnClick_example", selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), scrollers: pages_theme_request_theme_responsive_mobile_components_scrollers(scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(corners: "corners_example", roundness: 123, cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, outlineColor: "outlineColor_example", outlineStrength: "outlineStrength_example", tintBg: "tintBg_example", tintStrength: "tintStrength_example", floatShadow: "floatShadow_example", shadowColor: "shadowColor_example", shadowStrength: 123, scrimBg: "scrimBg_example", scrimText: "scrimText_example", mediaBg: "mediaBg_example", dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, lightboxBg: "lightboxBg_example", lightboxBlur: 123, modalBg: "modalBg_example", modalText: "modalText_example", modalRadius: 123, modalAnimation: "modalAnimation_example", modalMs: 123, toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, toastPosition: "toastPosition_example", toastOffset: 123, toastDurationMs: 123, toastErrorBg: "toastErrorBg_example", toastErrorText: "toastErrorText_example", skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123, skeletonStyle: "skeletonStyle_example", skeletonMs: 123, cardHover: "cardHover_example"), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, arrowSize: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, handleBg: "handleBg_example", handleText: "handleText_example", liveBg: "liveBg_example", liveText: "liveText_example", deviceFrame: "deviceFrame_example", playButtonSize: "playButtonSize_example", playButtonShape: "playButtonShape_example", avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), commerce: pages_theme_request_theme_responsive_mobile_components_commerce(moneyLocale: "moneyLocale_example", moneyDisplay: "moneyDisplay_example", moneyDecimals: "moneyDecimals_example", chipSelected: "chipSelected_example", stepperShape: "stepperShape_example", weekStart: "weekStart_example", clock: "clock_example", orderTheme: "orderTheme_example"), sheet: pages_theme_request_theme_responsive_mobile_components_sheet(position: "position_example", maxWidth: 123, padding: 123, closeOnBackdrop: "closeOnBackdrop_example", swipeToClose: "swipeToClose_example", closeIcon: "closeIcon_example", closeStyle: "closeStyle_example", titleSize: "titleSize_example", showHandle: "showHandle_example"), behaviour: pages_theme_request_theme_responsive_mobile_components_behaviour(smoothScroll: "smoothScroll_example", anchorOffset: 123, scrollSnap: "scrollSnap_example", snapAlign: "snapAlign_example", accordionExclusive: "accordionExclusive_example", inAppBrowserEscape: "inAppBrowserEscape_example"), overlay: pages_theme_request_theme_responsive_mobile_components_overlay(popupWidth: "popupWidth_example", entranceMs: "entranceMs_example"), disclosure: pages_theme_request_theme_responsive_mobile_components_disclosure(openAnimation: "openAnimation_example", openMs: 123), motion: pages_theme_request_theme_responsive_mobile_components_motion(uiEase: "uiEase_example", uiSpeed: 123), feedback: pages_theme_request_theme_responsive_mobile_components_feedback(successColor: "successColor_example", style: "style_example", showIcon: "showIcon_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example", pagePaddingX: 123, pagePaddingTop: 123, pagePaddingBottom: 123, contentAlignV: "contentAlignV_example", bottomZoneGap: 123, bottomZoneItemGap: 123, cornerInset: 123, cornerGap: 123, cornerAnchor: "cornerAnchor_example"), jumpNav: pages_theme_request_theme_responsive_mobile_components_jumpNav(minSections: "minSections_example", style: "style_example", sticky: "sticky_example", activeHighlight: "activeHighlight_example", overflowMobile: "overflowMobile_example", overflowDesktop: "overflowDesktop_example", align: "align_example", stickyOffset: 123, stickyBackground: "stickyBackground_example"), look: pages_theme_request_theme_responsive_mobile_components_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), media: pages_theme_request_theme_responsive_mobile_components_media(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), labels: pages_theme_request_theme_responsive_mobile_components_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), pageSettings: pages_theme_request_theme_responsive_mobile_components_pageSettings(consent: pages_theme_request_theme_responsive_mobile_components_pageSettings_consent(mode: "mode_example", regions: "regions_example", rememberDays: 123, position: "position_example", style: "style_example", showReject: false, googleConsentMode: false, granular: false, provider: "provider_example", respectGpc: false, gpcScope: "gpcScope_example", euMode: "euMode_example", usMode: "usMode_example", otherMode: "otherMode_example", reopenLink: "reopenLink_example", doNotSellLink: false, clientGeo: false, cmpTimeoutMs: 123, lucidaMode: "lucidaMode_example", reloadOnWithdraw: false, records: false, recordRetentionMonths: 123, googleMode: "googleMode_example", googleUrlPassthrough: false, googleAdsDataRedaction: false, googleWaitForUpdate: 123, googleRegionDefaults: false), pixelEvents: pages_theme_request_theme_responsive_mobile_components_pageSettings_pixelEvents(pageView: false, linkClick: false, linkClickEvent: "linkClickEvent_example", emailSignup: false, checkout: false, purchase: false, serverSide: false), shareCard: pages_theme_request_theme_responsive_mobile_components_pageSettings_shareCard(layout: "layout_example", avatarShape: "avatarShape_example", showAvatar: false, showTagline: false, tagline: "tagline_example", titleSize: 123, overlay: 123, customImage: "customImage_example", imageFit: "imageFit_example", focalX: 123, focalY: 123, template: "template_example", buttons: 123, taglineLines: 123, safeArea: 123, squareSafe: false, squareVariant: false, blockPages: "blockPages_example", showPrice: false), seo: pages_theme_request_theme_responsive_mobile_components_pageSettings_seo(index: false, follow: false, noarchive: false, noimageindex: false, ogType: "ogType_example", twitterCard: "twitterCard_example", twitterHandle: "twitterHandle_example", ogImageAlt: "ogImageAlt_example", siteName: "siteName_example", twitterSite: "twitterSite_example", lockedPreview: "lockedPreview_example", shareImageHost: "shareImageHost_example", schemaType: "schemaType_example", schemaSameAs: "schemaSameAs_example", schemaBlocks: false, includeInSitemap: false, verifyGoogle: "verifyGoogle_example", verifyBing: "verifyBing_example", verifyPinterest: "verifyPinterest_example", verifyYandex: "verifyYandex_example", verifyFacebook: "verifyFacebook_example", titleSuffix: "titleSuffix_example", descriptionMaxLength: 123, ogLocale: false, canonical: "canonical_example", canonicalUrl: "canonicalUrl_example", siteRecheckDays: 123, aiCrawlers: "aiCrawlers_example", llmsTxt: false, indexNow: false, renameRedirectDays: 123, preloadHero: false, listInSitemap: false, sitemapPriority: 123, focusKeyword: "focusKeyword_example", checklist: false, publishWarnings: false, previewTargets: "previewTargets_example", structuredData: false), posts: pages_theme_request_theme_responsive_mobile_components_pageSettings_posts(enabled: false, rss: false, perPage: 123), ai: pages_theme_request_theme_responsive_mobile_components_pageSettings_ai(autoAlt: false, autoAltOverwrite: false, seoSuggest: false), unpublished: pages_theme_request_theme_responsive_mobile_components_pageSettings_unpublished(mode: "mode_example", launchAt: Date(), redirectUrl: "redirectUrl_example", collectEmails: false), languageSwitcher: pages_theme_request_theme_responsive_mobile_components_pageSettings_languageSwitcher(position: "position_example", style: "style_example", align: "align_example", label: "label_example", autoDetect: "autoDetect_example"), pageNav: pages_theme_request_theme_responsive_mobile_components_pageSettings_pageNav(enabled: false, position: "position_example", style: "style_example", align: "align_example", showInNav: false, label: "label_example"), footer: pages_theme_request_theme_responsive_mobile_components_pageSettings_footer(align: "align_example", spacing: 123, opacity: 123, links: [pages_theme_request_theme_responsive_mobile_components_pageSettings_footer_links_inner(label: "label_example", url: "url_example")]), redirects: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects(rules: [pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner(from: "from_example", to: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner_to(), status: "TODO")]), favicon: pages_theme_request_theme_responsive_mobile_components_pageSettings_favicon(source: "source_example", url: "url_example", emoji: "emoji_example", shape: "shape_example", background: "background_example", appleBackground: "appleBackground_example", applePadding: 123, fallback: "fallback_example"), notFound: pages_theme_request_theme_responsive_mobile_components_pageSettings_notFound(mode: "mode_example", linkUrl: "linkUrl_example", showCode: false), accessibility: pages_theme_request_theme_responsive_mobile_components_pageSettings_accessibility(reducedMotion: "reducedMotion_example", showMotionToggle: false), domain: pages_theme_request_theme_responsive_mobile_components_pageSettings_domain(redirectPlatformUrl: false, wwwPreference: "wwwPreference_example"), browserChrome: pages_theme_request_theme_responsive_mobile_components_pageSettings_browserChrome(themeColor: "themeColor_example", custom: "custom_example", darkThemeColor: "darkThemeColor_example", appleStatusBar: "appleStatusBar_example"), emptyState: pages_theme_request_theme_responsive_mobile_components_pageSettings_emptyState(show: false), preview: pages_theme_request_theme_responsive_mobile_components_pageSettings_preview(banner: "banner_example", note: "note_example"), pwa: pages_theme_request_theme_responsive_mobile_components_pageSettings_pwa(enabled: false, display: "display_example", shortName: "shortName_example", maskablePadding: 123), analytics: pages_theme_request_theme_responsive_mobile_components_pageSettings_analytics(linkDetailRange: "linkDetailRange_example", campaigns: false, geo: "geo_example", funnel: false, digest: "digest_example", digestRecipients: "digestRecipients_example", digestTopLinks: false, digestCountries: false), revisions: pages_theme_request_theme_responsive_mobile_components_pageSettings_revisions(retentionCount: 123, autoSnapshotOnPublish: false), automations: pages_theme_request_theme_responsive_mobile_components_pageSettings_automations(welcomeEmail: false, welcomeSubject: "welcomeSubject_example", welcomeBody: "welcomeBody_example", abandonedCheckout: false, abandonedDelayMinutes: 123, abandonedSubject: "abandonedSubject_example", abandonedBody: "abandonedBody_example"), cache: pages_theme_request_theme_responsive_mobile_components_pageSettings_cache(cdn: false, sMaxAge: 123, staleWhileRevalidate: 123, cloudflarePurge: false, cloudflarePurgeMode: "cloudflarePurgeMode_example"), csp: pages_theme_request_theme_responsive_mobile_components_pageSettings_csp(nonce: false)))), desktop: nil)) // PagesResponsiveRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
PagesAPI.pagesResponsive(pageId: pageId, pagesResponsiveRequest: pagesResponsiveRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesResponsiveRequest** | [**PagesResponsiveRequest**](PagesResponsiveRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesSettings**
```swift
    open class func pagesSettings(pageId: String, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

A page’s search title and description, custom CSS, branding, password lock and per-block audiences.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 

// A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
PagesAPI.pagesSettings(pageId: pageId) { (response, error) in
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
 **pageId** | **String** |  | 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesTheme**
```swift
    open class func pagesTheme(pageId: String, pagesThemeRequest: PagesThemeRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Replace a page’s theme: layout, colours, background and font, as pages.main returns it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesThemeRequest = pages_theme_request(theme: pages_theme_request_theme(backgroundColor: "backgroundColor_example", textColor: "textColor_example", buttonColor: "buttonColor_example", accentColor: "accentColor_example", secondaryColor: "secondaryColor_example", fontFamily: "fontFamily_example", fontSource: "fontSource_example", typography: pages_theme_request_theme_typography(headingFont: "headingFont_example", buttonFont: "buttonFont_example", nameSize: 123, bodySize: 123, buttonSize: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", bodyWeight: "bodyWeight_example", nameWeight: "nameWeight_example", buttonWeight: "buttonWeight_example", nameCase: "nameCase_example", headingCase: "headingCase_example", textWrap: "textWrap_example", lineHeight: 123, letterSpacing: 123, headingLetterSpacing: 123, customFonts: [pages_theme_request_theme_typography_customFonts_inner(family: "family_example", url: "url_example", weight: 123, style: "style_example")]), layout: "layout_example", buttonStyle: "buttonStyle_example", buttonRadius: 123, backgroundType: "backgroundType_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, motion: pages_theme_request_theme_motion(level: "level_example", reveal: pages_theme_request_theme_motion_reveal(style: "style_example", distancePx: 123, durationMs: 123, easing: "easing_example", staggerMs: 123, thresholdPct: 123, once: false), progressBar: false, progress: pages_theme_request_theme_motion_progress(position: "position_example", thickness: 123, color: "color_example", gradientTo: "gradientTo_example", track: "track_example"), intro: "intro_example", introSkip: "introSkip_example", introSkipLabel: "introSkipLabel_example", introSkipPosition: "introSkipPosition_example", introDurationMs: 123, introRepeat: "introRepeat_example", introStyle: pages_theme_request_theme_motion_introStyle(background: "background_example", logoSize: 123, logoShape: "logoShape_example", nameSize: 123, entrance: "entrance_example", exit: "exit_example", exitMs: 123, tagline: "tagline_example"), cursor: "cursor_example", cursorEmoji: "cursorEmoji_example", cursorStyle: pages_theme_request_theme_motion_cursorStyle(size: 123, color: "color_example", borderWidth: 123, smoothing: 123, blendMode: "blendMode_example", hoverScale: 123), cursorTrail: false, trail: pages_theme_request_theme_motion_trail(size: 123, color: "color_example", count: 123, spacingMs: 123), effects: false, effectsPreset: "effectsPreset_example", effectsDefaults: pages_theme_request_theme_motion_effectsDefaults(block: [blocks_create_request_style_effects_block_inner(kind: "kind_example", trigger: "trigger_example", duration: 123, delay: 123, intensity: 123, easing: "easing_example", _repeat: 123, direction: "direction_example", color: "color_example", emoji: "emoji_example", separator: "separator_example", swap: "swap_example", order: "order_example", pauseOnHover: false, locale: "locale_example")], title: [nil], item: [nil], icon: [nil], media: [nil], button: [nil], value: [nil], avatar: [nil], name: [nil], bio: [nil], tagline: [nil], social: [nil], surface: [nil], input: [nil], divider: [nil], header: [nil], footer: [nil], controls: false, inherit: false), effectsIntensity: 123, effectsSpeed: 123, colorSchemeToggle: false, scheme: pages_theme_request_theme_motion_scheme(_default: "_default_example", toggle: pages_theme_request_theme_motion_scheme_toggle(enabled: false, placement: "placement_example", style: "style_example", size: 123), remember: "remember_example")), responsive: pages_theme_request_theme_responsive(mobile: pages_theme_request_theme_responsive_mobile(backgroundType: "backgroundType_example", backgroundColor: "backgroundColor_example", backgroundImageUrl: "backgroundImageUrl_example", backgroundVideoUrl: "backgroundVideoUrl_example", backgroundConfig: 123, typography: pages_theme_request_theme_responsive_mobile_typography(nameSize: 123, bodySize: 123, buttonSize: 123, lineHeight: 123, letterSpacing: 123, headingSize: 123, bioSize: 123, captionSize: 123, headingWeight: "headingWeight_example", headingLetterSpacing: 123), maxWidth: 123, components: pages_theme_request_theme_responsive_mobile_components(text: pages_theme_request_theme_responsive_mobile_components_text(dimming: "dimming_example", disabledOpacity: "disabledOpacity_example", dateFormat: "dateFormat_example"), inputs: pages_theme_request_theme_responsive_mobile_components_inputs(bg: "bg_example", text: "text_example", placeholder: "placeholder_example", borderColor: "borderColor_example", borderWidth: 123, borderStyle: "borderStyle_example", radius: 123, paddingY: 123, paddingX: 123, focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, shadow: "shadow_example", blur: 123, errorColor: "errorColor_example", scheme: "scheme_example", fontSize: 123, hoverBorderColor: "hoverBorderColor_example", labelColor: "labelColor_example", labelSize: 123), controls: pages_theme_request_theme_responsive_mobile_components_controls(accent: "accent_example", mark: "mark_example", border: "border_example", bg: "bg_example", size: 123, checkboxRadius: 123, checkStyle: "checkStyle_example", switchRadius: 123), slider: pages_theme_request_theme_responsive_mobile_components_slider(track: "track_example", fill: "fill_example", thumb: "thumb_example", trackHeight: 123, thumbSize: 123, thumbRadius: 123), buttons: pages_theme_request_theme_responsive_mobile_components_buttons(primaryBg: "primaryBg_example", primaryText: "primaryText_example", primaryBorder: "primaryBorder_example", borderWidth: 123, radius: 123, paddingY: 123, paddingX: 123, linkPadding: "linkPadding_example", shadow: "shadow_example", weight: "weight_example", textCase: "textCase_example", secondaryBg: "secondaryBg_example", secondaryText: "secondaryText_example", secondaryBorder: "secondaryBorder_example", ghostText: "ghostText_example", autoText: "autoText_example", hover: "hover_example", hoverAmount: 123, hoverBg: "hoverBg_example", hoverText: "hoverText_example", linkHover: "linkHover_example", feedbackStyle: "feedbackStyle_example", pressScale: 123, transitionMs: 123, transitionEase: "transitionEase_example", loadingStyle: "loadingStyle_example", fontSize: 123, gap: 123, secondaryBorderWidth: 123, ghostHoverTint: 123), page: pages_theme_request_theme_responsive_mobile_components_page(focusColor: "focusColor_example", focusWidth: 123, focusOffset: 123, focusStyle: "focusStyle_example", focusOnClick: "focusOnClick_example", selectionBg: "selectionBg_example", selectionText: "selectionText_example", caret: "caret_example", scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123, linkColor: "linkColor_example", linkHoverColor: "linkHoverColor_example", linkUnderline: "linkUnderline_example", cursor: "cursor_example"), scrollers: pages_theme_request_theme_responsive_mobile_components_scrollers(scrollbar: "scrollbar_example", scrollbarWidth: 123, scrollbarTrack: "scrollbarTrack_example", scrollbarThumb: "scrollbarThumb_example", scrollbarRadius: 123), surfaces: pages_theme_request_theme_responsive_mobile_components_surfaces(corners: "corners_example", roundness: 123, cardBg: "cardBg_example", cardBorder: "cardBorder_example", cardBorderWidth: 123, cardRadius: 123, cardShadow: "cardShadow_example", cardBlur: 123, outlineColor: "outlineColor_example", outlineStrength: "outlineStrength_example", tintBg: "tintBg_example", tintStrength: "tintStrength_example", floatShadow: "floatShadow_example", shadowColor: "shadowColor_example", shadowStrength: 123, scrimBg: "scrimBg_example", scrimText: "scrimText_example", mediaBg: "mediaBg_example", dividerColor: "dividerColor_example", dividerWidth: 123, dividerStyle: "dividerStyle_example", chipBg: "chipBg_example", chipText: "chipText_example", chipActiveBg: "chipActiveBg_example", chipActiveText: "chipActiveText_example", chipRadius: 123, tooltipBg: "tooltipBg_example", tooltipText: "tooltipText_example", tooltipRadius: 123, overlay: "overlay_example", overlayBlur: 123, lightboxBg: "lightboxBg_example", lightboxBlur: 123, modalBg: "modalBg_example", modalText: "modalText_example", modalRadius: 123, modalAnimation: "modalAnimation_example", modalMs: 123, toastBg: "toastBg_example", toastText: "toastText_example", toastRadius: 123, toastPosition: "toastPosition_example", toastOffset: 123, toastDurationMs: 123, toastErrorBg: "toastErrorBg_example", toastErrorText: "toastErrorText_example", skeletonBase: "skeletonBase_example", skeletonShine: "skeletonShine_example", skeletonRadius: 123, skeletonStyle: "skeletonStyle_example", skeletonMs: 123, cardHover: "cardHover_example"), widgets: pages_theme_request_theme_responsive_mobile_components_widgets(arrowBg: "arrowBg_example", arrowText: "arrowText_example", arrowBorder: "arrowBorder_example", arrowRadius: 123, arrowSize: 123, dot: "dot_example", dotActive: "dotActive_example", dotSize: 123, tabActiveText: "tabActiveText_example", chevronTurn: "chevronTurn_example", star: "star_example", starOff: "starOff_example", progressTrack: "progressTrack_example", progressFill: "progressFill_example", progressHeight: 123, progressRadius: 123, handleBg: "handleBg_example", handleText: "handleText_example", liveBg: "liveBg_example", liveText: "liveText_example", deviceFrame: "deviceFrame_example", playButtonSize: "playButtonSize_example", playButtonShape: "playButtonShape_example", avatarShape: "avatarShape_example", iconSize: 123, iconStroke: "iconStroke_example"), commerce: pages_theme_request_theme_responsive_mobile_components_commerce(moneyLocale: "moneyLocale_example", moneyDisplay: "moneyDisplay_example", moneyDecimals: "moneyDecimals_example", chipSelected: "chipSelected_example", stepperShape: "stepperShape_example", weekStart: "weekStart_example", clock: "clock_example", orderTheme: "orderTheme_example"), sheet: pages_theme_request_theme_responsive_mobile_components_sheet(position: "position_example", maxWidth: 123, padding: 123, closeOnBackdrop: "closeOnBackdrop_example", swipeToClose: "swipeToClose_example", closeIcon: "closeIcon_example", closeStyle: "closeStyle_example", titleSize: "titleSize_example", showHandle: "showHandle_example"), behaviour: pages_theme_request_theme_responsive_mobile_components_behaviour(smoothScroll: "smoothScroll_example", anchorOffset: 123, scrollSnap: "scrollSnap_example", snapAlign: "snapAlign_example", accordionExclusive: "accordionExclusive_example", inAppBrowserEscape: "inAppBrowserEscape_example"), overlay: pages_theme_request_theme_responsive_mobile_components_overlay(popupWidth: "popupWidth_example", entranceMs: "entranceMs_example"), disclosure: pages_theme_request_theme_responsive_mobile_components_disclosure(openAnimation: "openAnimation_example", openMs: 123), motion: pages_theme_request_theme_responsive_mobile_components_motion(uiEase: "uiEase_example", uiSpeed: 123), feedback: pages_theme_request_theme_responsive_mobile_components_feedback(successColor: "successColor_example", style: "style_example", showIcon: "showIcon_example"), spacing: pages_theme_request_theme_responsive_mobile_components_spacing(blockGap: 123, sectionPadding: 123, cardPadding: 123, innerGap: 123, maxWidth: 123, align: "align_example", pagePaddingX: 123, pagePaddingTop: 123, pagePaddingBottom: 123, contentAlignV: "contentAlignV_example", bottomZoneGap: 123, bottomZoneItemGap: 123, cornerInset: 123, cornerGap: 123, cornerAnchor: "cornerAnchor_example"), jumpNav: pages_theme_request_theme_responsive_mobile_components_jumpNav(minSections: "minSections_example", style: "style_example", sticky: "sticky_example", activeHighlight: "activeHighlight_example", overflowMobile: "overflowMobile_example", overflowDesktop: "overflowDesktop_example", align: "align_example", stickyOffset: 123, stickyBackground: "stickyBackground_example"), look: pages_theme_request_theme_responsive_mobile_components_look(titleSize: 123, titleWeight: "titleWeight_example", titleCase: "titleCase_example", titleTracking: "titleTracking_example", textSize: 123, textWeight: "textWeight_example", lineHeight: "lineHeight_example", valueSize: 123, valueWeight: "valueWeight_example", itemPadding: 123, gap: 123, mediaAspect: "mediaAspect_example", mediaFit: "mediaFit_example", maxWidth: 123, transitionMs: 123), media: pages_theme_request_theme_responsive_mobile_components_media(placeholder: "placeholder_example", reveal: "reveal_example", duration: 123, easing: "easing_example", delay: 123, background: "background_example", preload: "preload_example", nearMargin: 123, keepLastFrame: false, posterFit: "posterFit_example", srcset: "srcset_example", quality: 123, priority: "priority_example"), labels: pages_theme_request_theme_responsive_mobile_components_labels(report: "report_example", madeWith: "madeWith_example", footerText: "footerText_example", language: "language_example", pagesNav: "pagesNav_example", unpublished: "unpublished_example", emptyPage: "emptyPage_example", darkModeOn: "darkModeOn_example", lightModeOn: "lightModeOn_example", systemModeOn: "systemModeOn_example", darkLabel: "darkLabel_example", lightLabel: "lightLabel_example", colorScheme: "colorScheme_example", soundOn: "soundOn_example", soundOff: "soundOff_example", pauseBackground: "pauseBackground_example", playBackground: "playBackground_example", close: "close_example", search: "search_example", copied: "copied_example", linkCopied: "linkCopied_example", lockWrong: "lockWrong_example", previewCheckoutOff: "previewCheckoutOff_example", monthsShort: "monthsShort_example", verified: "verified_example", tags: "tags_example", socialProfiles: "socialProfiles_example", jumpNav: "jumpNav_example", moreImages: "moreImages_example", carouselPrevious: "carouselPrevious_example", carouselNext: "carouselNext_example", carouselGoTo: "carouselGoTo_example", view: "view_example", soldOut: "soldOut_example", passwordProtected: "passwordProtected_example", linkedPage: "linkedPage_example", openInNewTab: "openInNewTab_example", lockTitle: "lockTitle_example", lockText: "lockText_example", lockLabel: "lockLabel_example", lockButton: "lockButton_example", lockChecking: "lockChecking_example", lockNote: "lockNote_example", notFoundTitle: "notFoundTitle_example", notFoundText: "notFoundText_example", notFoundLink: "notFoundLink_example", postsTitle: "postsTitle_example", postsBack: "postsBack_example", postsNewer: "postsNewer_example", postsOlder: "postsOlder_example", postsEmpty: "postsEmpty_example", seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", comingSoonTitle: "comingSoonTitle_example", comingSoonText: "comingSoonText_example", waitlistPlaceholder: "waitlistPlaceholder_example", waitlistButton: "waitlistButton_example", waitlistDone: "waitlistDone_example", consentText: "consentText_example", consentAccept: "consentAccept_example", consentReject: "consentReject_example", consentPreferences: "consentPreferences_example", consentSave: "consentSave_example", consentAnalytics: "consentAnalytics_example", consentMarketing: "consentMarketing_example", consentSettings: "consentSettings_example", doNotSell: "doNotSell_example", motionPause: "motionPause_example", motionPlay: "motionPlay_example", languageSuggest: "languageSuggest_example", languageSuggestSwitch: "languageSuggestSwitch_example", inAppPrompt: "inAppPrompt_example", inAppOpen: "inAppOpen_example", inAppCopied: "inAppCopied_example", previewBanner: "previewBanner_example"), pageSettings: pages_theme_request_theme_responsive_mobile_components_pageSettings(consent: pages_theme_request_theme_responsive_mobile_components_pageSettings_consent(mode: "mode_example", regions: "regions_example", rememberDays: 123, position: "position_example", style: "style_example", showReject: false, googleConsentMode: false, granular: false, provider: "provider_example", respectGpc: false, gpcScope: "gpcScope_example", euMode: "euMode_example", usMode: "usMode_example", otherMode: "otherMode_example", reopenLink: "reopenLink_example", doNotSellLink: false, clientGeo: false, cmpTimeoutMs: 123, lucidaMode: "lucidaMode_example", reloadOnWithdraw: false, records: false, recordRetentionMonths: 123, googleMode: "googleMode_example", googleUrlPassthrough: false, googleAdsDataRedaction: false, googleWaitForUpdate: 123, googleRegionDefaults: false), pixelEvents: pages_theme_request_theme_responsive_mobile_components_pageSettings_pixelEvents(pageView: false, linkClick: false, linkClickEvent: "linkClickEvent_example", emailSignup: false, checkout: false, purchase: false, serverSide: false), shareCard: pages_theme_request_theme_responsive_mobile_components_pageSettings_shareCard(layout: "layout_example", avatarShape: "avatarShape_example", showAvatar: false, showTagline: false, tagline: "tagline_example", titleSize: 123, overlay: 123, customImage: "customImage_example", imageFit: "imageFit_example", focalX: 123, focalY: 123, template: "template_example", buttons: 123, taglineLines: 123, safeArea: 123, squareSafe: false, squareVariant: false, blockPages: "blockPages_example", showPrice: false), seo: pages_theme_request_theme_responsive_mobile_components_pageSettings_seo(index: false, follow: false, noarchive: false, noimageindex: false, ogType: "ogType_example", twitterCard: "twitterCard_example", twitterHandle: "twitterHandle_example", ogImageAlt: "ogImageAlt_example", siteName: "siteName_example", twitterSite: "twitterSite_example", lockedPreview: "lockedPreview_example", shareImageHost: "shareImageHost_example", schemaType: "schemaType_example", schemaSameAs: "schemaSameAs_example", schemaBlocks: false, includeInSitemap: false, verifyGoogle: "verifyGoogle_example", verifyBing: "verifyBing_example", verifyPinterest: "verifyPinterest_example", verifyYandex: "verifyYandex_example", verifyFacebook: "verifyFacebook_example", titleSuffix: "titleSuffix_example", descriptionMaxLength: 123, ogLocale: false, canonical: "canonical_example", canonicalUrl: "canonicalUrl_example", siteRecheckDays: 123, aiCrawlers: "aiCrawlers_example", llmsTxt: false, indexNow: false, renameRedirectDays: 123, preloadHero: false, listInSitemap: false, sitemapPriority: 123, focusKeyword: "focusKeyword_example", checklist: false, publishWarnings: false, previewTargets: "previewTargets_example", structuredData: false), posts: pages_theme_request_theme_responsive_mobile_components_pageSettings_posts(enabled: false, rss: false, perPage: 123), ai: pages_theme_request_theme_responsive_mobile_components_pageSettings_ai(autoAlt: false, autoAltOverwrite: false, seoSuggest: false), unpublished: pages_theme_request_theme_responsive_mobile_components_pageSettings_unpublished(mode: "mode_example", launchAt: Date(), redirectUrl: "redirectUrl_example", collectEmails: false), languageSwitcher: pages_theme_request_theme_responsive_mobile_components_pageSettings_languageSwitcher(position: "position_example", style: "style_example", align: "align_example", label: "label_example", autoDetect: "autoDetect_example"), pageNav: pages_theme_request_theme_responsive_mobile_components_pageSettings_pageNav(enabled: false, position: "position_example", style: "style_example", align: "align_example", showInNav: false, label: "label_example"), footer: pages_theme_request_theme_responsive_mobile_components_pageSettings_footer(align: "align_example", spacing: 123, opacity: 123, links: [pages_theme_request_theme_responsive_mobile_components_pageSettings_footer_links_inner(label: "label_example", url: "url_example")]), redirects: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects(rules: [pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner(from: "from_example", to: pages_theme_request_theme_responsive_mobile_components_pageSettings_redirects_rules_inner_to(), status: "TODO")]), favicon: pages_theme_request_theme_responsive_mobile_components_pageSettings_favicon(source: "source_example", url: "url_example", emoji: "emoji_example", shape: "shape_example", background: "background_example", appleBackground: "appleBackground_example", applePadding: 123, fallback: "fallback_example"), notFound: pages_theme_request_theme_responsive_mobile_components_pageSettings_notFound(mode: "mode_example", linkUrl: "linkUrl_example", showCode: false), accessibility: pages_theme_request_theme_responsive_mobile_components_pageSettings_accessibility(reducedMotion: "reducedMotion_example", showMotionToggle: false), domain: pages_theme_request_theme_responsive_mobile_components_pageSettings_domain(redirectPlatformUrl: false, wwwPreference: "wwwPreference_example"), browserChrome: pages_theme_request_theme_responsive_mobile_components_pageSettings_browserChrome(themeColor: "themeColor_example", custom: "custom_example", darkThemeColor: "darkThemeColor_example", appleStatusBar: "appleStatusBar_example"), emptyState: pages_theme_request_theme_responsive_mobile_components_pageSettings_emptyState(show: false), preview: pages_theme_request_theme_responsive_mobile_components_pageSettings_preview(banner: "banner_example", note: "note_example"), pwa: pages_theme_request_theme_responsive_mobile_components_pageSettings_pwa(enabled: false, display: "display_example", shortName: "shortName_example", maskablePadding: 123), analytics: pages_theme_request_theme_responsive_mobile_components_pageSettings_analytics(linkDetailRange: "linkDetailRange_example", campaigns: false, geo: "geo_example", funnel: false, digest: "digest_example", digestRecipients: "digestRecipients_example", digestTopLinks: false, digestCountries: false), revisions: pages_theme_request_theme_responsive_mobile_components_pageSettings_revisions(retentionCount: 123, autoSnapshotOnPublish: false), automations: pages_theme_request_theme_responsive_mobile_components_pageSettings_automations(welcomeEmail: false, welcomeSubject: "welcomeSubject_example", welcomeBody: "welcomeBody_example", abandonedCheckout: false, abandonedDelayMinutes: 123, abandonedSubject: "abandonedSubject_example", abandonedBody: "abandonedBody_example"), cache: pages_theme_request_theme_responsive_mobile_components_pageSettings_cache(cdn: false, sMaxAge: 123, staleWhileRevalidate: 123, cloudflarePurge: false, cloudflarePurgeMode: "cloudflarePurgeMode_example"), csp: pages_theme_request_theme_responsive_mobile_components_pageSettings_csp(nonce: false)))), desktop: nil), components: pages_theme_request_theme_components(text: nil, inputs: nil, controls: nil, slider: nil, buttons: nil, page: nil, scrollers: nil, surfaces: nil, widgets: nil, commerce: nil, sheet: nil, behaviour: nil, overlay: nil, disclosure: nil, motion: nil, feedback: nil, spacing: nil, jumpNav: nil, look: nil, media: nil, labels: nil, pageSettings: nil)), draft: false) // PagesThemeRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
PagesAPI.pagesTheme(pageId: pageId, pagesThemeRequest: pagesThemeRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesThemeRequest** | [**PagesThemeRequest**](PagesThemeRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesUnpublish**
```swift
    open class func pagesUnpublish(pageId: String, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Take a page offline.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Take a page offline.
PagesAPI.pagesUnpublish(pageId: pageId, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pagesUpdate**
```swift
    open class func pagesUpdate(pageId: String, pagesUpdateRequest: PagesUpdateRequest, idempotencyKey: String? = nil, completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import LinkyHub

let pageId = "pageId_example" // String | 
let pagesUpdateRequest = pages_update_request(seoTitle: "seoTitle_example", seoDescription: "seoDescription_example", ogImageUrl: "ogImageUrl_example", customCss: "customCss_example", hideBranding: false, linkSettings: pages_update_request_linkSettings(linkRouting: "linkRouting_example", utmSource: "utmSource_example", utmMedium: "utmMedium_example", utmCampaign: "utmCampaign_example", utmContent: "utmContent_example", defaultFollow: "defaultFollow_example", autoSponsored: false, sponsoredDomains: ["sponsoredDomains_example"], followDomains: ["followDomains_example"], nofollowDomains: ["nofollowDomains_example"], defaultGate: "defaultGate_example", attributionDays: 123)) // PagesUpdateRequest | 
let idempotencyKey = "idempotencyKey_example" // String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours. (optional)

// Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).
PagesAPI.pagesUpdate(pageId: pageId, pagesUpdateRequest: pagesUpdateRequest, idempotencyKey: idempotencyKey) { (response, error) in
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
 **pageId** | **String** |  | 
 **pagesUpdateRequest** | [**PagesUpdateRequest**](PagesUpdateRequest.md) |  | 
 **idempotencyKey** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] 

### Return type

**JSONValue**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

