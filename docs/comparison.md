# Percona Server for MongoDB feature comparison

Percona Server for MongoDB {{psmdb_version}} extends [MongoDB Community Edition {{psmdb_version}}](https://www.mongodb.com/docs/v{{psmdb_version}}/introduction/) with enterprise features.

|                        | PSMDB  | MongoDB  |
|------------------------| ------ | -------- |
| **Storage Engines**    | - [WiredTiger](https://docs.mongodb.org/manual/core/wiredtiger/) (default) <br> - [Percona Memory Engine](inmemory.md) | - [WiredTiger](https://docs.mongodb.org/manual/core/wiredtiger/) (default) <br>- [In-Memory](https://www.mongodb.com/docs/v{{psmdb_version}}/core/inmemory/) (Enterprise only)|
| **Encryption-at-Rest** | - Key servers = [Hashicorp Vault](vault.md), [KMIP](kmip.md) <br> - Fully open source | - Key server = KMIP <br> - Enterprise only |
| Built-in `createBackup` command | [NO (removed in 9.0.8-1)](hot-backup.md) | NO |
| **LDAP Authentication**| (legacy) [LDAP authentication with SASL](authentication.md) | Enterprise only |
| **LDAP Authorization** | [YES](authorization.md)| Enterprise only |
| **Kerberos Authentication** | [YES](authentication.md)| Enterprise only |
| **AWS IAM authentication** | [YES](aws-iam.md)   | MongoDB Atlas|
| **Audit Logging**      | [YES](audit-logging.md) | Enterprise only |
| **Log redaction**      | [YES](log-redaction.md) | Enterprise only |
| **SNMP Monitoring**    | NO                      | Enterprise only |
| **Database profiler**  | [YES](rate-limit.md) with the [`--rateLimit`](#profiling-rate-limiting) argument | YES

## Profiling Rate Limiting

Profiling Rate Limiting was added to *Percona Server for MongoDB* in v3.4 with the `--rateLimit` argument. Since v3.6, MongoDB Community (and Enterprise) Edition includes a similar option [slowOpSampleRate](https://www.mongodb.com/docs/manual/reference/configuration-options/#mongodb-setting-operationProfiling.slowOpSampleRate). Please see [Profiling Rate Limit](rate-limit.md) for more information.