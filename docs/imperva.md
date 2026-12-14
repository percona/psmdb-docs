# Integration with Imperva Data Security Fabric (DSF) 

!!! note "Version added: [8.0.8-3](release_notes/8.0.8-3.md)"

Integrating Percona Server for MongoDB with [Imperva Data Security Fabric (DSF) :octicons-link-external-16:](https://www.thalestct.com/imperva-data-security-fabric/) by Thales enables enterprise-grade auditing, monitoring, and behavioral analytics for sensitive data activity.

Data Security Fabric (DSF) includes three core components:

* DSF Hub (Sonar): The central platform that ingests, stores, and normalizes audit data from your MongoDB instances.
* Database Activity Monitoring (DAM): Enforces policies for access control and behavioral inspection, enabling real-time detection of unauthorized activity or misuse.
* Data Risk Analytics (DRA): Applies machine learning and behavior modeling to uncover anomalies, prioritize risk, and provide actionable intelligence for security and compliance teams.

Together, these components provide continuous compliance coverage, rapid breach detection, and scalable visibility across hybrid or cloud-hosted MongoDB deployments.

## How it works

Percona Server for MongoDB uses native audit logging that captures detailed user actions, administrative events, and query operations. These audit logs are ingested into the Imperva DSF Hub, where they are normalized, stored securely, and analyzed. Administrators can define policies, monitor activity, and trigger alerts based on access behavior. 

You can also run Percona Server for MongoDB binaries that include debug symbols. Debug symbols don't change the content of the audit log. Instead, they make the server compatible with monitoring tools that use runtime instrumentation, so these tools can collect more detailed telemetry and diagnostic data from the running `mongod` process.

!!! note 

    You can include debug symbols by [building Percona Server for MongoDB from the source code](install/source.md).

This integration provides the following benefits:

* Deep visibility into MongoDB operations through audit logs and runtime instrumentation
* Automated compliance via audit-ready reporting
* Behavioral threat detection tailored to MongoDB workloads
* Scalable protection across on-premises, hybrid, and cloud deployments

## Version compatibility

* Percona Server for MongoDB 8.0.8-3 and later
* Imperva DSF version 14.9 or later

The integration is also available in earlier major versions of Percona Server for MongoDB, starting with 6.0.21-18 and 7.0.18-11.

## Configuration

For setup instructions, consult the [Percona Server for MongoDB Onboarding Steps
 :octicons-link-external-16:](https://docs-cybersec.thalesgroup.com/bundle/onboarding-databases-to-sonar-reference-guide/page/Percona-Server-for-MongoDB-Onboarding-Steps_48368154.html).





