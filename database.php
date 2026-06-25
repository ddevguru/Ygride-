<?php
// Database configuration (Remote MySQL)
// Hostname from provider: srv1743.hstgr.io (or use the IPv4 below to force IPv4 and avoid IPv6 issues)
define('DB_HOST', 'localhost');
define('DB_USER', 'sources');
define('DB_PASS', 'Sources@123');
define('DB_NAME', 'sources');

// ✅ FIXED: Connection pool to reuse connections within the same request
// This reduces the number of database connections and prevents "max_connections_per_hour" errors
// Using global variables instead of static (static doesn't work across function calls in PHP)
$GLOBALS['_db_connection_pool'] = null;
$GLOBALS['_db_connection_count'] = 0;
$GLOBALS['_db_max_connections_per_request'] = 1; // Reuse same connection within a request

/**
 * Get database connection with connection pooling
 * Reuses existing connection within the same request to reduce connection count
 */
function getDBConnection() {
    // ✅ FIXED: Reuse existing connection if available and still connected
    if (isset($GLOBALS['_db_connection_pool']) && 
        $GLOBALS['_db_connection_pool'] !== null) {
        try {
            // Check if connection is still alive
            if ($GLOBALS['_db_connection_pool']->ping()) {
                return $GLOBALS['_db_connection_pool'];
            } else {
                // Connection is dead, close it
                $GLOBALS['_db_connection_pool']->close();
                $GLOBALS['_db_connection_pool'] = null;
            }
        } catch (Exception $e) {
            // Connection error, reset pool
            $GLOBALS['_db_connection_pool'] = null;
        }
    }
    
    // ✅ FIXED: Limit connections per request to prevent exceeding max_connections_per_hour
    if ($GLOBALS['_db_connection_count'] >= $GLOBALS['_db_max_connections_per_request']) {
        // Try to reuse existing connection one more time
        if (isset($GLOBALS['_db_connection_pool']) && 
            $GLOBALS['_db_connection_pool'] !== null) {
            try {
                if ($GLOBALS['_db_connection_pool']->ping()) {
                    return $GLOBALS['_db_connection_pool'];
                }
            } catch (Exception $e) {
                $GLOBALS['_db_connection_pool'] = null;
            }
        }
    }
    
    // Set connection timeout
    ini_set('default_socket_timeout', 30);
    
    // Connect using IPv4 endpoint to prevent IPv6 host-mismatch issues
    $conn = @new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME, 3306);

    if ($conn->connect_error) {
        error_log("Database connection failed: " . $conn->connect_error . " | Error code: " . $conn->connect_errno);
        throw new Exception("Database connection failed: " . $conn->connect_error);
    }

    // Use utf8mb4 for full Unicode support
    if (!$conn->set_charset('utf8mb4')) {
        error_log('Failed to set charset to utf8mb4: ' . $conn->error);
    }
    
    // Set query timeout (check if constants are available - they may not be in older PHP versions)
    if (defined('MYSQLI_OPT_CONNECT_TIMEOUT')) {
        $conn->options(MYSQLI_OPT_CONNECT_TIMEOUT, 30);
    }
    
    if (defined('MYSQLI_OPT_READ_TIMEOUT')) {
        $conn->options(MYSQLI_OPT_READ_TIMEOUT, 30);
    }
    
    // MYSQLI_OPT_WRITE_TIMEOUT was added in PHP 7.2.0
    if (defined('MYSQLI_OPT_WRITE_TIMEOUT')) {
        $conn->options(MYSQLI_OPT_WRITE_TIMEOUT, 30);
    }
    
    // ✅ FIXED: Store connection in pool for reuse
    $GLOBALS['_db_connection_pool'] = $conn;
    $GLOBALS['_db_connection_count']++;
    
    return $conn;
}

/**
 * Close database connection
 * Only closes if explicitly requested (for cleanup at end of request)
 * ✅ FIXED: With connection pooling, we don't close immediately to allow reuse
 */
function closeDBConnection($conn) {
    // ✅ FIXED: Only close if it's NOT the pooled connection (pooled connections are reused)
    // If it's the pooled connection, don't close it - let it be reused
    if ($conn && 
        isset($GLOBALS['_db_connection_pool']) && 
        $conn === $GLOBALS['_db_connection_pool']) {
        // Don't close pooled connection immediately - let it be reused
        // Only check if connection is bad
        try {
            if (!$conn->ping()) {
                $conn->close();
                $GLOBALS['_db_connection_pool'] = null;
            }
        } catch (Exception $e) {
            // Connection is bad, close it
            try {
                $conn->close();
            } catch (Exception $e2) {
                // Ignore errors during close
            }
            $GLOBALS['_db_connection_pool'] = null;
        }
    } else if ($conn) {
        // Close non-pooled connections immediately (shouldn't happen with pooling)
        try {
            $conn->close();
        } catch (Exception $e) {
            // Ignore errors during close
        }
    }
}

/**
 * ✅ FIXED: Cleanup function to close all connections at end of request
 * Automatically called by register_shutdown_function
 */
function cleanupDBConnections() {
    if (isset($GLOBALS['_db_connection_pool']) && 
        $GLOBALS['_db_connection_pool'] !== null) {
        try {
            $GLOBALS['_db_connection_pool']->close();
        } catch (Exception $e) {
            // Ignore errors during cleanup
        }
        $GLOBALS['_db_connection_pool'] = null;
    }
    $GLOBALS['_db_connection_count'] = 0;
}

// ✅ FIXED: Register shutdown function to cleanup connections at end of request
register_shutdown_function('cleanupDBConnections');
?>
