data "aws_iam_policy_document" "pod_identity_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole", "sts:TagSession"]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

resource "aws_iam_policy" "lb_controller" {
  name        = "${var.cluster_name}-lb-controller-policy"
  policy      = file("${path.module}/policies/aws-lb-controller.json")
  description = "Load Balancer Controller Addon"
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-lb-controller-policy"
  })
}

resource "aws_iam_policy" "autoscaler_controller" {
  name = "${var.cluster_name}-autoscaler-controller-policy"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Action" : [
          "autoscaling:SetDesiredCapacity",
          "autoscaling:TerminateInstanceInAutoScalingGroup"
        ],
        "Resource" : "*",
        "Condition" : {
          "StringEquals" : {
            "aws:ResourceTag/k8s.io/cluster-autoscaler/enabled" : "true",
            "aws:ResourceTag/k8s.io/cluster-autoscaler/${var.cluster_name}" : "owned"
          }
        }
      },
      {
        "Effect" : "Allow",
        "Action" : [
          "autoscaling:DescribeAutoScalingGroups",
          "autoscaling:DescribeAutoScalingInstances",
          "autoscaling:DescribeLaunchConfigurations",
          "autoscaling:DescribeScalingActivities",
          "autoscaling:DescribeTags",
          "ec2:DescribeImages",
          "ec2:DescribeInstanceTypes",
          "ec2:DescribeLaunchTemplateVersions",
          "ec2:GetInstanceTypesFromInstanceRequirements",
          "eks:DescribeNodegroup"
        ],
        "Resource" : "*"
      }
    ]
  })
  description = "AutoScaler Controller Addon"
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-autoscaler-controller-policy"
  })
}

resource "aws_iam_role" "lb_controller_role" {
  name               = "${var.cluster_name}-lb-controller-role"
  assume_role_policy = data.aws_iam_policy_document.pod_identity_trust.json
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-lb-controller-role"
  })
}

resource "aws_iam_role" "autoscaler_controller_role" {
  name               = "${var.cluster_name}-autoscaler-controller-role"
  assume_role_policy = data.aws_iam_policy_document.pod_identity_trust.json
  tags = merge(var.tags, {
    Name = "${var.name_prefix}-autoscaler-controller-role"
  })
}

resource "aws_iam_role_policy_attachment" "lb_controller" {
  policy_arn = aws_iam_policy.lb_controller.arn
  role       = aws_iam_role.lb_controller_role.name
}

resource "aws_iam_role_policy_attachment" "autoscaler_controller" {
  policy_arn = aws_iam_policy.autoscaler_controller.arn
  role       = aws_iam_role.autoscaler_controller_role.name
}