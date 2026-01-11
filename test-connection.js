/**
 * Network Connection Tester for Cofre Mobile App
 * Run this from mobile app directory: node test-connection.js
 */

const http = require('http');

const API_URL = 'http://192.168.1.7:8000';
const TEST_ENDPOINT = '/api/videos';

console.log('🔍 Testing connection to Cofre backend...\n');
console.log('   Target:', API_URL + TEST_ENDPOINT);
console.log('   Timestamp:', new Date().toISOString());
console.log('─'.repeat(50));

const makeRequest = (url) => {
  return new Promise((resolve, reject) => {
    const startTime = Date.now();

    const req = http.get(url, (res) => {
      let data = '';

      res.on('data', (chunk) => {
        data += chunk;
      });

      res.on('end', () => {
        const elapsed = Date.now() - startTime;
        resolve({
          success: true,
          statusCode: res.statusCode,
          headers: res.headers,
          elapsed,
          dataLength: data.length
        });
      });
    });

    req.on('error', (error) => {
      const elapsed = Date.now() - startTime;
      reject({
        success: false,
        error: error.message,
        code: error.code,
        elapsed
      });
    });

    req.setTimeout(5000, () => {
      req.destroy();
      reject({
        success: false,
        error: 'Request timeout',
        code: 'ETIMEDOUT',
        elapsed: 5000
      });
    });
  });
};

// Test 1: Ping backend root
console.log('\n📡 Test 1: Connecting to backend root...');
makeRequest(API_URL)
  .then(result => {
    console.log('   ✅ SUCCESS');
    console.log('   Status:', result.statusCode);
    console.log('   Time:', result.elapsed + 'ms');

    // Test 2: API endpoint
    console.log('\n📡 Test 2: Testing API endpoint...');
    return makeRequest(API_URL + TEST_ENDPOINT);
  })
  .then(result => {
    console.log('   ✅ SUCCESS');
    console.log('   Status:', result.statusCode);
    console.log('   Time:', result.elapsed + 'ms');
    console.log('   Data length:', result.dataLength, 'bytes');

    console.log('\n' + '─'.repeat(50));
    console.log('🎉 All tests passed! Backend is reachable.');
    console.log('─'.repeat(50));
    console.log('\n💡 If mobile app still fails:');
    console.log('   1. Check Cloudflare WARP is disabled');
    console.log('   2. Restart mobile app (close completely)');
    console.log('   3. Check mobile device is on same WiFi network');
    console.log('   4. Try running: npm start --reset-cache\n');
  })
  .catch(error => {
    console.log('   ❌ FAILED');
    console.log('   Error:', error.error);
    console.log('   Code:', error.code);
    console.log('   Time:', error.elapsed + 'ms');

    console.log('\n' + '─'.repeat(50));
    console.log('❌ Connection failed! Possible causes:');
    console.log('─'.repeat(50));

    if (error.code === 'ETIMEDOUT') {
      console.log('\n⏱️  TIMEOUT - Backend not responding');
      console.log('   • Backend server might not be running');
      console.log('   • Firewall blocking port 8000');
      console.log('   • Wrong IP address\n');
    } else if (error.code === 'ECONNREFUSED') {
      console.log('\n🚫 CONNECTION REFUSED');
      console.log('   • Backend server is not running');
      console.log('   • Port 8000 is closed');
      console.log('   • Start backend: php artisan serve --host=0.0.0.0 --port=8000\n');
    } else if (error.code === 'EHOSTUNREACH') {
      console.log('\n🌐 HOST UNREACHABLE');
      console.log('   • IP address incorrect or device not on network');
      console.log('   • Check IP with: ipconfig');
      console.log('   • Verify mobile device on same WiFi\n');
    } else {
      console.log('\n❓ UNKNOWN ERROR');
      console.log('   Error:', error.error);
      console.log('   Code:', error.code);
      console.log('\n   Troubleshooting:');
      console.log('   1. Disable Cloudflare WARP');
      console.log('   2. Run fix-network.bat as Administrator');
      console.log('   3. Restart backend server');
      console.log('   4. Check Windows Firewall settings\n');
    }
  });
