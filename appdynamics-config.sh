#!/bin/bash
# AppDynamics configuration script
# This script installs and configures AppDynamics at container startup using environment variables

echo "Installing AppDynamics PHP Agent..."

# Find the agent directory
cd /opt/appdynamics
AGENT_DIR=$(ls -d appdynamics-php-agent-* 2>/dev/null | head -1)

if [ -z "$AGENT_DIR" ]; then
    echo "ERROR: AppDynamics agent directory not found!"
    exit 1
fi

cd "$AGENT_DIR"

# Set default values
APPD_CONTROLLER_PORT=${APPD_CONTROLLER_PORT:-443}
APPD_CONTROLLER_SSL=${APPD_CONTROLLER_SSL:-true}

# Build SSL argument
if [ "$APPD_CONTROLLER_SSL" == "true" ]; then
    SSL_ARG="-s"
else
    SSL_ARG=""
fi

# Install the agent
echo "Running AppDynamics installer..."
./install.sh $SSL_ARG \
    -a="${APPD_ACCOUNT_NAME}@${APPD_ACCESS_KEY}" \
    "${APPD_CONTROLLER_HOST}" \
    "${APPD_CONTROLLER_PORT}" \
    "${APPD_APP_NAME}" \
    "${APPD_TIER_NAME}" \
    "${APPD_NODE_NAME}"

if [ $? -eq 0 ]; then
    echo "AppDynamics agent installed successfully:"
    echo "  Controller: ${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}"
    echo "  Application: ${APPD_APP_NAME}"
    echo "  Tier: ${APPD_TIER_NAME}"
    echo "  Node: ${APPD_NODE_NAME}"
else
    echo "ERROR: AppDynamics installation failed!"
    exit 1
fi
