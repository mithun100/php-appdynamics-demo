FROM php:8.2-apache

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libssl-dev \
    libcurl4-openssl-dev \
    pkg-config \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Install AppDynamics PHP Agent
# IMPORTANT: Download the agent manually and place it in the project root directory
# Agent file expected: appdynamics-php-agent-x64-linux.tar.bz2
# Download from: https://download.appdynamics.com/

# Agent version - update this if you download a different version
ARG APPD_AGENT_VERSION=25.4.0.1368

# Copy AppDynamics agent from build context (must be manually placed in project root)
COPY appdynamics-php-agent-x64-linux-${APPD_AGENT_VERSION}.tar.bz2 /opt/appdynamics/

# Extract AppDynamics agent
RUN cd /opt/appdynamics && \
    tar xjf appdynamics-php-agent-x64-linux-${APPD_AGENT_VERSION}.tar.bz2

# Copy AppDynamics configuration script
COPY appdynamics-config.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/appdynamics-config.sh

# Note: AppDynamics configuration is done at container startup via environment variables
# See docker-compose.yml for configuration values

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Copy application code
COPY . /var/www/html/

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80

# Start Apache with AppDynamics configuration
CMD ["/bin/bash", "-c", "/usr/local/bin/appdynamics-config.sh && apache2-foreground"]