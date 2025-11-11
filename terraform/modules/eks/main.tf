# modules/eks/main.tf (snippet)
resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = aws_iam_role.eks_cluster.arn
  # vpc config omitted
}

resource "aws_eks_node_group" "platform" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "platform-ng"
  node_role_arn   = aws_iam_role.eks_nodes.arn
  scaling_config {
    desired_size = 3
    min_size     = 2
    max_size     = 8
  }
  instance_types = ["m6i.large"]
}

# create per-team nodegroups (optional):
resource "aws_eks_node_group" "team_a" {
  count = var.create_team_nodegroups ? 1 : 0
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "team-a-ng"
  node_role_arn   = aws_iam_role.eks_nodes.arn
  labels = { tenant = "team-a" }
}
