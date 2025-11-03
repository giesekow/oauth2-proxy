#!/bin/sh
set -e

OAUTH2_PROXY_OIDC_ISSUER_URL="${OAUTH2_PROXY_OIDC_ISSUER_URL:-http://keycloak:8080/realms/oauth}"
DEFAULT_CHECK_URL="$OAUTH2_PROXY_OIDC_ISSUER_URL/.well-known/openid-configuration"
OAUTH2_PROXY_PROVIDER_CHECK_URL="${OAUTH2_PROXY_PROVIDER_CHECK_URL:-$DEFAULT_CHECK_URL}"



echo "⏳ Waiting for OIDC provider..."
until curl -fsS -o /dev/null "$OAUTH2_PROXY_PROVIDER_CHECK_URL"; do
  sleep 3
  echo "⏳ Waiting for OIDC provider at $OAUTH2_PROXY_PROVIDER_CHECK_URL..."
done

echo "✅ OIDC provider is ready. Starting OAuth2 Proxy..."
oauth2-proxy
