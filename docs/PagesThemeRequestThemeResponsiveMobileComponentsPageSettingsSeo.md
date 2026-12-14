# PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsSeo

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**index** | **Bool** | Let search engines list the page. Default true (drafts and locked pages are never indexed). | [optional] 
**follow** | **Bool** | Let search engines follow the page’s links. Default true. | [optional] 
**noarchive** | **Bool** | Ask search engines not to keep a cached copy. Default false. | [optional] 
**noimageindex** | **Bool** | Ask search engines not to index the page’s images. Default false. | [optional] 
**ogType** | **String** | Open Graph type. Default profile. | [optional] 
**twitterCard** | **String** | X/Twitter card size. Default summary_large_image. | [optional] 
**twitterHandle** | **String** | The creator’s X handle (twitter:creator). | [optional] 
**ogImageAlt** | **String** | Alt text of the share image. Default the page title. | [optional] 
**siteName** | **String** | og:site_name, {name}/{username} filled in. Default {name}. | [optional] 
**twitterSite** | **String** | twitter:site handle. Default none. | [optional] 
**lockedPreview** | **String** | Password-protected pages: full shares name and bio as usual; minimal shares only the name. Default full. | [optional] 
**shareImageHost** | **String** | Served through your own site (proxy): site links the share image on your address (needs a proxy snippet copied after this option existed). Default linkyhub. | [optional] 
**schemaType** | **String** | What the page is about. Default Person. | [optional] 
**schemaSameAs** | **String** | auto: the social links become sameAs. Default auto. | [optional] 
**schemaBlocks** | **Bool** | Include the blocks’ nodes (FAQ, products, events, reviews, videos, locations, releases). Default true. | [optional] 
**includeInSitemap** | **Bool** | List the page in sitemaps. Default true (never when not indexed). | [optional] 
**verifyGoogle** | **String** | google-site-verification content. | [optional] 
**verifyBing** | **String** | msvalidate.01 content. | [optional] 
**verifyPinterest** | **String** | p:domain_verify content. | [optional] 
**verifyYandex** | **String** | yandex-verification content. | [optional] 
**verifyFacebook** | **String** | facebook-domain-verification content. | [optional] 
**titleSuffix** | **String** | Appended to the title, e.g. \&quot; | Shop\&quot;. Default none. | [optional] 
**descriptionMaxLength** | **Int** | Trim the description at a word boundary to this length. Unset &#x3D; as written. | [optional] 
**ogLocale** | **Bool** | Emit og:locale and og:locale:alternate from the page’s languages. Default true. | [optional] 
**canonical** | **String** | auto: site URL &gt; custom domain &gt; Linky Hub URL; verified: like auto, but the site URL only once the site check has passed; url: canonicalUrl. Default auto. | [optional] 
**canonicalUrl** | **String** | The canonical when canonical is url. | [optional] 
**siteRecheckDays** | **Int** | canonical verified: re-run the site check this often (days); a site that no longer serves the page loses the mark. 0 &#x3D; never. Default 7. | [optional] 
**aiCrawlers** | **String** | On a custom domain, robots.txt allows or blocks AI crawlers (GPTBot, ClaudeBot, PerplexityBot…). Default allow. | [optional] 
**llmsTxt** | **Bool** | Serve an llms.txt for the page (/{username}/llms.txt, /llms.txt on a custom domain). Default false. | [optional] 
**indexNow** | **Bool** | Tell IndexNow engines (Bing, Yandex…) when the page changes. Default false. | [optional] 
**renameRedirectDays** | **Int** | After a username change, the old /{username} redirects here for this many days. Default 0 (off). | [optional] 
**preloadHero** | **Bool** | Load the header avatar first (fetchpriority&#x3D;high) for a faster LCP. Default false. | [optional] 
**listInSitemap** | **Bool** | List the page in the linkyhub.net sitemap. Default false. | [optional] 
**sitemapPriority** | **Double** | Sitemap priority, 0–1. Default 0.5 (not emitted when unset). | [optional] 
**focusKeyword** | **String** | Keyword the SEO checklist looks for in title, description, name and alt text. | [optional] 
**checklist** | **Bool** | Show the SEO checklist in the editor. Default true. | [optional] 
**publishWarnings** | **Bool** | Show the count of open SEO checklist items on the Publish button. Default true. | [optional] 
**previewTargets** | **String** | Previews in the SEO tab: all (Google, iMessage, X), google, share (iMessage and X) or none. Default all. | [optional] 
**structuredData** | **Bool** | One schema.org JSON-LD graph: ProfilePage and its entity, plus FAQ, products, events, reviews, videos, releases and locations from blocks (schemaBlocks; each block can opt out). Default false. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


