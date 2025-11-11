Airflow EKS OSS Multi-Tenant Execution Kit — 5 Teams

Files included:
- terraform/: Terraform module skeletons for EKS, namespaces, IRSA
- helm/: values.yaml tuned for multi-tenant Airflow on EKS
- ci/: GitHub Actions CI template for DAG lint/test/publish
- k8s/: example namespace, quotas, network policy
- dags/: sample DAG template
- secrets/: ExternalSecrets example for AWS Secrets Manager
- monitoring/: Prometheus alert rules
- runbooks/: runbooks for common incidents
- kt_slides/: KT session outlines (markdown)
- README.md: this file

Download the zip file: /mnt/data/airflow-eks-multitenant-kit.zip
