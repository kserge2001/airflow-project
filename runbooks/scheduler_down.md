# Runbook: Scheduler down / no heartbeats

**Symptoms**: `airflow_scheduler_heartbeat` absent; new tasks not scheduled.

**Immediate actions**:
1. Check scheduler pods: `kubectl get pods -n airflow -l component=scheduler`
2. Inspect logs: `kubectl logs <scheduler-pod> -n airflow`
3. If scheduler CrashLoopBackOff, describe pod: `kubectl describe pod <pod> -n airflow`
4. Temporarily scale scheduler to 0 then back to 2: `kubectl scale deployment airflow-scheduler --replicas=0 -n airflow` then `--replicas=2`
5. Check DB connections: ensure RDS is accessible. Check RDS CPU/Connections.
6. If metadata DB is down, follow DB failover runbook.

**Post-incident**: collect logs, create incident ticket, run root cause analysis.
