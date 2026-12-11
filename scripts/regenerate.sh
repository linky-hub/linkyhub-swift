#!/usr/bin/env bash
# Regenerates Sources/LinkyHub/{APIs,Models,Infrastructure} and docs/ from the OpenAPI spec.
# Needs Node (npx) and a JDK 11+. Sources/LinkyHub/LinkyHub.swift and Package.swift are hand-written and kept.
set -euo pipefail
cd "$(dirname "$0")/.."
# Fetch the latest spec: the linkyhub-openapi repo first, the live API as a fallback.
curl -fsSL https://raw.githubusercontent.com/linky-hub/linkyhub-openapi/main/openapi.json -o spec/openapi.json \
  || curl -fsSL https://linkyhub.net/api/v3/openapi.json -o spec/openapi.json
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
node scripts/prepare-spec.js spec/openapi.json "$tmp/spec.json"
npx -y @openapitools/openapi-generator-cli generate -i "$tmp/spec.json" -g swift6 -o "$tmp/out" \
  --global-property apiTests=false,modelTests=false \
  --additional-properties=projectName=LinkyHub,useSPMFileStructure=true,responseAs=AsyncAwait,hideGenerationTimestamp=true
for d in APIs Models Infrastructure; do rm -rf Sources/LinkyHub/$d; cp -R "$tmp/out/Sources/LinkyHub/$d" Sources/LinkyHub/; done
rm -rf docs && cp -R "$tmp/out/docs" docs
# The generator guards this Apple-only import with !os(macOS), which breaks Linux builds.
perl -0pi -e 's/#if !os\(macOS\)\nimport MobileCoreServices/#if canImport(MobileCoreServices)\nimport MobileCoreServices/' Sources/LinkyHub/Infrastructure/URLSessionImplementations.swift
# Linux: URLSession and URLRequest live in FoundationNetworking.
find Sources -name "*.swift" -exec grep -L "canImport(FoundationNetworking)" {} + | xargs grep -l "^import Foundation$" | xargs perl -0pi -e 's/^import Foundation\n/import Foundation\n#if canImport(FoundationNetworking)\nimport FoundationNetworking\n#endif\n/m'
# Linux: the pre-UTType MIME lookup is CoreServices-only; fall back to octet-stream where it is missing.
perl -0pi -e 's/(\} else \{\n)(\s*if let uti = UTTypeCreatePreferredIdentifierForTag.*?\n\s*return "application\/octet-stream"\n)/$1            #if canImport(CoreServices) || canImport(MobileCoreServices)\n$2            #else\n            return "application\/octet-stream"\n            #endif\n/s' Sources/LinkyHub/Infrastructure/URLSessionImplementations.swift
