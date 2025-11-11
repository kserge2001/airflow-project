# modules/irsa/main.tf (snippet)
resource "aws_iam_role" "airflow_tasks" {
  name = "airflow-tasks-role-${var.cluster_name}"
  assume_role_policy = data.aws_iam_policy_document.irsa_assume.json
}

# attach policies needed to access S3/SecretsManager
resource "aws_iam_role_policy_attachment" "s3" {
  role       = aws_iam_role.airflow_tasks.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}
