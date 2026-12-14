#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "WxJava: target module test with Java 8 and system mvn (wrapper 3.5.2 lacks -ntp)"
mvn -B -ntp -pl weixin-java-common -am test -Dtest=WxCryptUtilTest -DfailIfNoTests=false
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
