#!/usr/bin/with-contenv bashio
# ==============================================================================
# Prepare OctoPrint
# s6-overlay docs: https://github.com/just-containers/s6-overlay
# ==============================================================================
set -e
export BASEDIR="--basedir /data/config/octoprint"

if [ ! -e /data/python/octoprint/bin/octoprint ]; then
    if [ -e /data/python/octoprint ]; then
        echo "Existing OctoPrint Python environment is incomplete. Back up your data and rebuild it; see the add-on documentation." >&2
        exit 1
    fi
    uv venv --seed --python /usr/bin/python3 /data/python/octoprint
    uv pip install --python /data/python/octoprint/bin/python "octoprint==${OCTOPRINT_VERSION}"
fi

if ! /data/python/octoprint/bin/octoprint $BASEDIR --version; then
    echo "OctoPrint cannot start. Back up your data and rebuild its Python environment; see the add-on documentation." >&2
    exit 1
fi

# Create initial OctoPrint config, if missing.
if [ ! -f /data/config/octoprint/config.yaml ]; then
    mkdir -p /data/config/octoprint
fi

# Update OctoPrint config with settings for the addon to behave properly.
updateConfig()
{
    # octoprint $BASEDIR config set --bool api.allowCrossOrigin true
    octoprint $BASEDIR config set folder.generated "/tmp/octoprint/generated"
    octoprint $BASEDIR config set folder.timelapse_tmp "/tmp/octoprint/timelapse/tmp"
    # octoprint $BASEDIR config set --bool server.allowFraming true
    octoprint $BASEDIR config set server.commands.serverRestartCommand "/scripts/octoprint_restart.sh"
    octoprint $BASEDIR config set server.commands.systemRestartCommand "/scripts/system_restart.sh"
    octoprint $BASEDIR config set server.commands.systemShutdownCommand "/scripts/system_shutdown.sh"
    octoprint $BASEDIR config set webcam.ffmpeg "/usr/bin/ffmpeg"
}
updateConfig

# Other setting changes, if needed. E.g. creating a user.
# Update OctoPrint config with customized settings, not strictly required for addon to work but helps with features.
# updateConfigCustom() {
    # Add user, if needed.
    # { # Make sure Ingress user for OctoPrint exists.
    #     bashio::log.notice "Ensure Ingress user (homeassistant) exist."
    #     if ! octoprint --basedir /data/config/octoprint user list | grep -q 'homeassistant'; then
    #         new_password=$(date +%s | sha256sum | base64 | head -c 32 ; echo)
    #         octoprint --basedir /data/config/octoprint user add --password "$new_password" --admin homeassistant # 2> /dev/null
    #     fi
    # } || { # catch
    #     bashio::log.warning "Failed to ensure Ingress user exists, may not be able to launch."
    # }
    # Trusted networks, access control etc.
# }
