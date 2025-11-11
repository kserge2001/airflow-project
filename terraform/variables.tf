variable "cluster_name" { type = string }
variable "aws_region" { type = string }
variable "create_team_nodegroups" { type = bool, default = false }
variable "namespaces" { type = map(any), default = {} }
