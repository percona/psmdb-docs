# LDAP configuration parameters

Use these parameters to tune LDAP authentication and authorization in Percona
Server for MongoDB. Configure LDAP first with the
[NativeLDAP configuration guide](ldap-setup.md).

The server parameters on this page apply to `mongod` and `mongos` with LDAP
configured. Unless a section specifies another version, the parameters are
available throughout the Percona Server for MongoDB 8.0 series.

For startup settings, use the configuration file or command-line options.
For runtime changes, use the [`setParameter` command](set-parameter.md).
Runtime changes affect only the instance that receives the command.
Add persistent settings to each instance's configuration file.

## userToDN cache parameters

The userToDN cache requires Percona Server for MongoDB 8.0.21-9 or later.
The cache stores username-to-distinguished-name (DN) results to reduce LDAP
queries during authentication and authorization.

Configure transformation rules through `security.ldap.userToDNMapping`.
For rule syntax, see [Username transformation](authorization.md#username-transformation).

These optional integer parameters control the cache at startup and runtime:

| Parameter | Default | Accepted values and effect |
| --- | --- | --- |
| `ldapUserToDNCacheTTLSeconds` | `30` | Seconds that a cache entry remains valid. Range: `0`–`86400`. Set `0` to disable the cache. |
| `ldapUserToDNCacheSize` | `10000` | Maximum number of cached entries. Range: `0`–`1000000`. Set `0` to disable the cache. |

For example, add these settings to your LDAP-enabled instance's configuration file:

```yaml
setParameter:
  ldapUserToDNCacheTTLSeconds: 60
  ldapUserToDNCacheSize: 20000
```

## userToDN cache invalidation

The server clears the userToDN cache when you change any of these parameters at runtime:

| Parameter | Effect of the change |
| --- | --- |
| `ldapUserToDNMapping` | Replaces the username transformation rules. |
| `ldapUserToDNCacheTTLSeconds` | Changes the cache entry lifetime. |
| `ldapUserToDNCacheSize` | Changes the cache capacity. |
| `ldapServers` | Changes the LDAP server list and invalidates LDAP connections. |
| `ldapQueryUser` | Changes the bind user and invalidates LDAP connections. |
| `ldapQueryPassword` | Changes the bind password and invalidates LDAP connections. |

## Monitor userToDNCache

Percona Server for MongoDB exposes LDAP userToDN cache statistics in the `db.serverStatus()` output when the server is configured to use LDAP authentication with `--ldapServers`.

The `ldap.userToDNCache` document reports the status and performance of the in-memory Least Recently Used (LRU) cache that maps LDAP usernames to Distinguished Names (DNs). You can use this information to verify whether the cache is enabled, monitor cache usage, and identify whether LDAP lookups are being served from cache or sent to the LDAP server.

### View LDAP userToDN cache statistics

Run the following command:

```javascript
db.serverStatus().ldap.userToDNCache
```

??? example "Output"
    ```{.json .no-copy}
    {
      "enabled": true,
      "maxSize": 10000,
      "currentSize": 42,
      "ttlSeconds": 30,
      "hits": 1847,
      "misses": 63,
      "invalidations": 2
    }
    ```

The following table describes the fields returned in the `ldap.userToDNCache` document.

| **Field** | **Description** |
|-------|-------------|
| `enabled` | Indicates whether the LDAP user-to-DN cache is active.<br><br>The cache is disabled when either `ldapUserToDNCacheTTLSeconds` or `ldapUserToDNCacheSize` is set to `0`.<br><br>When disabled, all user-to-DN lookups are sent directly to the LDAP server. |
| `maxSize` | The maximum number of `username-to-DN mappings` that can be stored in the cache.<br><br>Corresponds to the `ldapUserToDNCacheSize` server parameter.<br><br>When the cache reaches this limit, the least recently used entry is evicted.|
| `currentSize` | The current number of `username-to-DN` mappings stored in the cache. |
| `ttlSeconds` | The time-to-live (TTL) for cache entries, in seconds.<br><br>Corresponds to the `ldapUserToDNCacheTTLSeconds` server parameter.<br><br>Entries older than this value are treated as expired and are not served from the cache. |
| `hits` | The number of `mapUserToDN` lookups served from the cache since the last cache invalidation.|
| `misses` | The number of `mapUserToDN` lookups not served from the cache since the last cache invalidation.<br><br>A miss occurs when an entry is missing or has expired.|
| `invalidations` | The total number of cache invalidations since server startup.<br><br>Unlike `hits` and `misses`, this counter does not reset. |

!!! note
    The `hits` and `misses` counters reset to `0` on each cache invalidation. `invalidations` never resets.

### Calculate the cache hit rate

You can calculate the hit rate for the current cache generation using the following command:

```javascript
var c = db.serverStatus().ldap.userToDNCache;
var total = c.hits + c.misses;
var hitRate = total > 0 ? c.hits / total : null;
```

A higher hit rate means more LDAP `userToDN` lookups are served from cache, reducing requests to the LDAP server.

!!! note
    If `hits` and `misses` drop sharply and `invalidations` increases, an LDAP-related runtime parameter was likely changed. This does not necessarily indicate degraded cache performance.

## Connection pool parameters

Percona Server for MongoDB always uses a connection pool for LDAP bind requests.
The default pool size is two connections.
The `ldapUseConnectionPool` setting does not disable Percona Server for MongoDB's
connection pool.

Use this optional parameter to change the pool size at startup or runtime:

| Parameter | Type | Default | Accepted values and effect |
| --- | --- | --- | --- |
| `ldapConnectionPoolSizePerHost` | Integer | `2` | Positive integer that controls the LDAP connection pool size. |

For example, set the pool size to five connections:

=== "Runtime"

    ```javascript
    db.adminCommand({setParameter: 1, ldapConnectionPoolSizePerHost: 5})
    ```

=== "Configuration file"

    ```yaml
    setParameter:
      ldapConnectionPoolSizePerHost: 5
    ```

## LDAP cache refresh parameters

The LDAP user cache stores user authorization information.
The userToDN cache stores username-to-DN results.
The server periodically invalidates cached `$external` users by default.
Subsequent operations retrieve the user information again.

Percona Server for MongoDB 8.0.20-8 or later also supports periodic refresh.
Set `ldapShouldRefreshUserCacheEntries` to `true` at startup to select refresh
instead of periodic invalidation.
The server checks cached `$external` users at each refresh interval.
The server replaces entries when their roles change.
The server invalidates entries for users that no longer exist.
If the refresh fails, the server invalidates all cached `$external` users.

These optional parameters control the strategy and its interval:

| Parameter | Type | Default | Availability | Accepted values and effect |
| --- | --- | --- | --- | --- |
| `ldapShouldRefreshUserCacheEntries` | Boolean | `false` | 8.0.20-8 or later; startup only | `true` selects periodic refresh. `false` selects periodic invalidation. |
| `ldapUserCacheRefreshInterval` | Integer | `30` | 8.0.20-8 or later; startup and runtime | Refresh interval in seconds when `ldapShouldRefreshUserCacheEntries` is `true`. Range: `1`–`86400`. |
| `ldapUserCacheInvalidationInterval` | Integer | `30` | Throughout the 8.0 series; startup and runtime | Invalidation interval in seconds when `ldapShouldRefreshUserCacheEntries` is `false`. For version 8.0.20-8 or later, the accepted range is `1`–`86400`. |

Shorter intervals increase LDAP query frequency.
Longer intervals can delay updates to cached authorization information.

### Periodic refresh

To enable periodic refresh, add these settings to your configuration file before
you start the instance:

```yaml
setParameter:
  ldapShouldRefreshUserCacheEntries: true
  ldapUserCacheRefreshInterval: 300
```

For an instance that uses periodic refresh, change the interval at runtime with this command:

```javascript
db.adminCommand({
  setParameter: 1,
  ldapUserCacheRefreshInterval: 300
})
```

The runtime command changes only the interval.
The startup setting controls the refresh strategy.

### Periodic invalidation

To retain periodic invalidation, use these startup settings:

```yaml
setParameter:
  ldapShouldRefreshUserCacheEntries: false
  ldapUserCacheInvalidationInterval: 30
```

For an instance that uses periodic invalidation, change the interval at runtime
with this command:

```javascript
db.adminCommand({
  setParameter: 1,
  ldapUserCacheInvalidationInterval: 60
})
```

## LDAP server and bind parameters

These parameters control LDAP server selection, credentials, and username
transformation. Use their `security.ldap` configuration options at startup.
Use the server parameter names with `setParameter` at runtime.
Do not place these runtime-only parameter names under `setParameter` in a startup
configuration file.

| Runtime parameter | Startup configuration option | Type and default | Purpose |
| --- | --- | --- | --- |
| `ldapServers` | `security.ldap.servers` | String; empty by default | Comma-separated LDAP server addresses in `host:port` format. Configure the servers for your LDAP deployment. |
| `ldapQueryUser` | `security.ldap.bind.queryUser` | String; empty by default | Bind account used for LDAP queries, such as a DN for simple binds. |
| `ldapQueryPassword` | `security.ldap.bind.queryPassword` | String; empty by default | Password for the bind account. |
| `ldapUserToDNMapping` | `security.ldap.userToDNMapping` | String that contains a JSON array; default `[{match: "(.+)", substitution: "{0}"}]` | Rules that transform usernames into DNs. The default leaves the username unchanged. |
| `ldapTimeoutMS` | `security.ldap.timeoutMS` | Integer; default `10000` | Timeout in milliseconds for LDAP responses. |

For bind configuration and credentials, follow the
[NativeLDAP configuration guide](ldap-setup.md).
For TLS settings, see [Transport security](ldap-setup.md#configure-tlsssl-connection-for-percona-server-for-mongodb).

The following optional parameters support startup and runtime changes through
`setParameter`:

| Parameter | Type | Default | Effect |
| --- | --- | --- | --- |
| `ldapFollowReferrals` | Boolean | `false` | Allows LDAP referrals with the same bind credentials when `true`. See [LDAP referrals](authorization.md#ldap-referrals). |
| `ldapDebug` | Boolean | `false` | Enables LDAP connection debug information when `true`. |

*[DN]: Distinguished Name
