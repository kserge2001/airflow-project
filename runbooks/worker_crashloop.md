# Runbook: Worker pod crashloop

**Symptoms**: Worker pods crashloop; many task retries.

**Immediate actions**:
1. Get failing pod logs: `kubectl logs <pod> -n team-a`
2. Check pod events: `kubectl describe pod <pod> -n team-a`
3. If crash due to OOM: increase LimitRange or resource request for that team's namespace or adjust task resource requests in DAG.
4. If an image pull failure: check ECR permissions or image presence.
5. If node failure: cordon/drain and restart nodegroup replacement.

**Post-incident**: adjust quotas/limits and update DAG task resource requests.
