<?php
// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

echo "<!DOCTYPE html>";
echo "<html>";
echo "<head>";
echo "    <title>PHP AppDynamics Demo</title>";
echo "    <style>";
echo "        body { font-family: Arial, sans-serif; max-width: 800px; margin: 50px auto; padding: 20px; background: #f5f5f5; }";
echo "        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }";
echo "        h1 { color: #0066cc; margin-top: 0; }";
echo "        .info-box { background: #e8f4f8; padding: 20px; border-radius: 5px; margin: 20px 0; }";
echo "        .status { font-size: 18px; margin: 10px 0; }";
echo "        .active { color: #28a745; font-weight: bold; }";
echo "        .inactive { color: #dc3545; font-weight: bold; }";
echo "    </style>";
echo "</head>";
echo "<body>";
echo "    <div class='container'>";
echo "        <h1>🚀 Hello from PHP with AppDynamics!</h1>";
echo "        <p>This is a simple PHP application running in Docker with AppDynamics APM monitoring.</p>";
echo "        ";
echo "        <div class='info-box'>";
echo "            <h3>📊 System Information</h3>";
echo "            <div class='status'>PHP Version: <strong>" . phpversion() . "</strong></div>";
echo "            <div class='status'>Server Time: <strong>" . date('Y-m-d H:i:s') . "</strong></div>";
echo "            <div class='status'>Request ID: <strong>" . uniqid() . "</strong></div>";
echo "        </div>";
echo "        ";
echo "        <div class='info-box'>";
echo "            <h3>🔍 AppDynamics Monitoring Status</h3>";

if (extension_loaded('appdynamics_agent')) {
    echo "            <div class='status active'>✅ AppDynamics Agent: ACTIVE</div>";
    echo "            <p>Application is being monitored by AppDynamics APM.</p>";
    echo "            <ul>";
    echo "                <li>Application: <strong>" . (getenv('APPD_APP_NAME') ?: 'N/A') . "</strong></li>";
    echo "                <li>Tier: <strong>" . (getenv('APPD_TIER_NAME') ?: 'N/A') . "</strong></li>";
    echo "                <li>Node: <strong>" . (getenv('APPD_NODE_NAME') ?: 'N/A') . "</strong></li>";
    echo "                <li>Controller: <strong>" . (getenv('APPD_CONTROLLER_HOST') ?: 'N/A') . "</strong></li>";
    echo "            </ul>";
} else {
    echo "            <div class='status inactive'>⚠️ AppDynamics Agent: NOT ACTIVE</div>";
    echo "            <p>AppDynamics monitoring is not currently active.</p>";
}

echo "        </div>";
echo "    </div>";
echo "</body>";
echo "</html>";
?>
