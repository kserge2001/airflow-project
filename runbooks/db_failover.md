# Runbook: Metadata DB failover (RDS Postgres Multi-AZ)

**Symptoms**: Airflow cannot connect to metadata DB; tasks fail with DB connection errors.

**Immediate actions**:
1. Check RDS status in AWS Console. If Multi-AZ failover occurred, monitor until available.
2. If RDS is unhealthy, attempt a failover: `aws rds reboot-db-instance --db-instance-identifier <id> --force-failover`
3. If restore from snapshot required, restore to a new instance and update Kubernetes `Secret` containing DB endpoint; restart Airflow scheduler and webserver.
4. Run DB health check: `SELECT 1;` against meta DB.

**Post-incident**: verify DAG statuses, replay failed runs if necessary, and notify stakeholders.
