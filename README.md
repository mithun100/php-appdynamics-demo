# PHP AppDynamics Demo

> **Simple and Clean**: A minimal PHP application demonstrating AppDynamics APM monitoring!

A simple "Hello World" PHP application with **AppDynamics APM monitoring** integrated. This project showcases how to monitor PHP applications with AppDynamics in a Docker container.

## 🏗️ Architecture

```
┌──────────────────┐
│   PHP Apache     │
│  Application     │◄──── AppDynamics Agent
│  (Port 8080)     │       (with Java Proxy)
└──────────────────┘
```

## 📋 Features

- **PHP 8.2** with Apache web server
- **AppDynamics APM** agent for application monitoring
- **Centralized configuration** via `.env` file
- **Docker** and **Docker Compose** for easy deployment
- **Platform compatibility** - Runs on both ARM64 (Apple Silicon) and AMD64 using emulation
- Simple "Hello PHP" page showing monitoring status

## 🚀 Quick Start

### Prerequisites

- Docker and Docker Compose installed
- **AppDynamics PHP Agent** downloaded (see step 1 below)
- AppDynamics Controller account with credentials
- Port 8080 available

### 1. Download AppDynamics PHP Agent

**⚠️ REQUIRED STEP - Application will not build without this**

1. Visit the [AppDynamics Download Portal](https://download.appdynamics.com/)
2. Log in with your AppDynamics credentials
3. Navigate to: **Application Server Agents** → **PHP Agent**
4. Download: `appdynamics-php-agent-x64-linux-<version>.tar.bz2`
5. **Rename the file** to: `appdynamics-php-agent-x64-linux.tar.bz2` (remove version number)
6. **Place it in the project root directory**: `/Users/mithunb/php-appdynamics-mongodb/`

```bash
# Verify the file is in place
ls -lh appdynamics-php-agent-x64-linux.tar.bz2
```

### 2. Navigate to Project

```bash
cd /Users/mithunb/php-appdynamics-mongodb
```

### 3. Configure Environment Variables

**All configuration is centralized in the `.env` file.**

Copy the example environment file:

```bash
cp .env.example .env
```

Edit `.env` and update with your AppDynamics credentials:

```bash
# Required: Update these with your actual AppDynamics credentials
APPD_CONTROLLER_HOST=your-controller.saas.appdynamics.com
APPD_ACCOUNT_NAME=your-account-name
APPD_ACCESS_KEY=your-access-key

# Optional: Customize application naming
APPD_APP_NAME=PHP-MongoDB-App
APPD_TIER_NAME=PHP-Web-Tier
APPD_NODE_NAME=PHP-Node-1
```

**Where to find AppDynamics values:**

- Log into your AppDynamics Controller
- Go to Settings → License → Account
- Copy your Account Name and Access Key
- Controller Host is typically: `<account>.saas.appdynamics.com`

**MongoDB & Port Configuration:**
The `.env` file also contains MongoDB credentials and port mappings. Defaults work fine for local development.

### 4. Run the Application

```bash
# Build with the AppDynamics agent
docker-compose build

# Start the container
docker-compose up -d
```

### 5. Access the Application

**PHP Application**: http://localhost:8080

The page will show:

- Hello message
- PHP version and system info
- AppDynamics monitoring status
- Controller connection details

## 🔧 Configuration

### Centralized Configuration

**All configuration is managed in a single `.env` file** - no need to edit multiple files!

The `.env` file contains:

- AppDynamics Controller credentials
- Application naming (App, Tier, Node)
- Port mapping

**Configuration values**:

```bash
# AppDynamics
APPD_CONTROLLER_HOST=your-controller.saas.appdynamics.com
APPD_ACCOUNT_NAME=your-account-name
APPD_ACCESS_KEY=your-access-key
APPD_APP_NAME=PHP-Demo-App
APPD_TIER_NAME=PHP-Web-Tier
APPD_NODE_NAME=PHP-Node-1

# Port
PHP_APP_PORT=8080
```

### AppDynamics Agent Installation

**📦 The AppDynamics agent MUST be manually downloaded and placed in the project root.**

**File Requirements:**

- **Filename**: Keep the version number in filename (e.g., `appdynamics-php-agent-x64-linux-25.4.0.1368.tar.bz2`)
- **Location**: Project root directory
- **Download from**: [AppDynamics Download Portal](https://download.appdynamics.com/)

**Why manual download?**
AppDynamics requires authentication to download agents. The agent is automatically installed during the Docker build process when present.

**Version Management:**
Update the `APPD_AGENT_VERSION` in the `Dockerfile` to match your downloaded version.

**Verify Installation:**
After building, check if the agent is loaded:

```bash
docker exec php-appdynamics-app php -m | grep appdynamics
# Should output: appdynamics_agent
```

**Platform Note:**
The container is configured to run as `linux/amd64` platform, which works on both Intel/AMD processors and Apple Silicon (ARM64) Macs using Docker's emulation layer.

## 📊 Application Endpoint

### Main Page

```
GET http://localhost:8080/
```

Displays:

- Hello message
- PHP version and server time
- AppDynamics monitoring status
- Controller configuration details

## 🧪 Testing the Application

### 1. Check Application Health

```bash
curl http://localhost:8080/
```

### 2. Generate Traffic (for AppDynamics monitoring)

Generate some traffic to see metrics in your AppDynamics Controller:

```bash
# Simple load test
for i in {1..50}; do
  curl -s http://localhost:8080/ > /dev/null
  echo "Request $i completed"
  sleep 1
done
```

### 3. Verify AppDynamics Monitoring

Check your AppDynamics Controller dashboard for:

- Application: `PHP-Demo-App`
- Tier: `PHP-Web-Tier`
- Node: `PHP-Node-1`

The application should appear within a few minutes of generating traffic.

## 🔍 Monitoring with AppDynamics

Once the AppDynamics agent is configured and traffic is generated:

1. **View Application in Controller**:

   - Log into your AppDynamics Controller
   - Navigate to Applications
   - Find "PHP-Demo-App"

2. **Key Metrics to Monitor**:

   - Response Times
   - Error rates
   - Throughput
   - Transaction performance

3. **Transaction Snapshots**:
   - View detailed transaction traces
   - Analyze performance patterns
   - Identify bottlenecks

## 🛠️ Development

### Project Structure

```
php-appdynamics-demo/
├── index.php                                    # Main application file
├── Dockerfile                                   # PHP app with AppD agent
├── docker-compose.yml                          # Container setup
├── appdynamics-config.sh                       # AppD configuration script
├── .env                                        # Environment variables (CREATE THIS!)
├── .gitignore                                  # Git ignore rules
├── README.md                                   # This file
└── appdynamics-php-agent-x64-linux-*.tar.bz2  # AppD agent (download manually)
```

### Modifying the Application

1. Edit `index.php` for application logic
2. Restart the PHP container:
   ```bash
   docker-compose restart php-app
   ```

### Viewing Logs

```bash
# PHP Application logs
docker logs -f php-appdynamics-app

# Follow live logs
docker-compose logs -f
```

## 🐛 Troubleshooting

### AppDynamics Agent Not Loading

**Problem**: Agent showing as "Not Active" on the webpage

**Solution**:

```bash
# Check if agent extension is loaded
docker exec php-appdynamics-app php -m | grep appdynamics

# Check if proxy is running
docker exec php-appdynamics-app ps aux | grep java

# View AppDynamics logs
docker exec php-appdynamics-app ls -la /opt/appdynamics/appdynamics-php-agent-linux_x64/logs/
```

**Common causes**:

- Agent file not downloaded or wrong location
- Wrong architecture (must use `linux/amd64` platform)
- Invalid controller credentials in `.env`

### AppDynamics Agent Not Reporting to Controller

**Problem**: Agent loaded but not visible in Controller

**Checklist**:

1. **Verify credentials** in `.env` file
2. **Check agent is loaded**: `docker exec php-appdynamics-app php -m | grep appdynamics`
3. **View AppD configuration**: `docker exec php-appdynamics-app cat /usr/local/etc/php/conf.d/appdynamics_agent.ini`
4. **Review PHP logs**: `docker logs php-appdynamics-app`
5. **Generate traffic**: Agent needs some requests to start reporting
6. **Rebuild if needed**: `docker-compose build --no-cache && docker-compose up -d`

### Port Conflicts

**Problem**: Port 8080 already in use

**Solution**:
Edit `.env` file and change port:

```bash
PHP_APP_PORT=9090  # Change from 8080
```

Then restart:

```bash
docker-compose down
docker-compose up -d
```

## 🧹 Cleanup

### Stop and Remove Container

```bash
docker-compose down
```

## 📚 Additional Resources

- [AppDynamics PHP Agent Documentation](https://docs.appdynamics.com/latest/en/application-monitoring/install-app-server-agents/php-agent)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [PHP Official Documentation](https://www.php.net/manual/en/)

## 💡 Key Learning Points

This project demonstrates:

- ✅ PHP application containerization with Docker
- ✅ AppDynamics APM integration and configuration
- ✅ Platform compatibility (ARM64/AMD64)
- ✅ Centralized environment-based configuration
- ✅ Application monitoring best practices

---

**Need Help?** Check the troubleshooting section or review Docker logs for detailed error messages.
