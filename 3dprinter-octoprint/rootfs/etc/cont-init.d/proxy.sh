#!/usr/bin/with-contenv bashio
# ==============================================================================
# Add-on: 3dprinter-octoprint
# Configures proxy
# ==============================================================================
set -e -o pipefail

addon_ip=$(bashio::app.ip_address)
ingress_port=$(bashio::app.ingress_port)
supervisor_ip=$(bashio::supervisor.ip_address)
camera_url=$(bashio::config 'camera_url')
if [[ -z "$addon_ip" || -z "$ingress_port" || -z "$supervisor_ip" ]]; then
    bashio::log.error "Cannot configure ingress: missing add-on or Supervisor network information"
    exit 1
fi

# Generate proxy configuration for internal and external access
bashio::var.json \
    trusted_proxies "$(bashio::config 'trusted_proxies')" \
    camera_url "$camera_url" \
    | tempio \
        -template /usr/share/tempio/caddy/Caddyfile.internal_external.gtpl \
        -out /etc/caddy/sites-enabled/internal_external.caddy

# Generate proxy configuration for access by Ingress
bashio::var.json \
    addon_ip "$addon_ip" \
    ingress_port "^$ingress_port" \
    supervisor_ip "$supervisor_ip" \
    camera_url "$camera_url" \
    | tempio \
        -template /usr/share/tempio/caddy/Caddyfile.ingress.gtpl \
        -out /etc/caddy/sites-enabled/ingress.caddy

caddy validate --config /etc/caddy/Caddyfile