// Assumed by the Nullstone agent to open SSM sessions; no long-lived keys.
resource "aws_iam_role" "adminer" {
  name               = "adminer-${local.resource_name}"
  tags               = local.tags
  assume_role_policy = data.aws_iam_policy_document.adminer_assume.json
}

data "aws_iam_policy_document" "adminer_assume" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:SetSourceIdentity",
    ]

    principals {
      type        = "AWS"
      identifiers = [local.ns_agent_user_arn]
    }
  }
}

resource "aws_iam_role_policy" "adminer" {
  name   = "AllowSSMSession"
  role   = aws_iam_role.adminer.name
  policy = data.aws_iam_policy_document.adminer.json
}

data "aws_iam_policy_document" "adminer" {
  statement {
    sid     = "AllowSSMSession"
    effect  = "Allow"
    actions = ["ssm:StartSession"]

    resources = [
      aws_instance.this.arn,
      "arn:aws:ssm:${data.aws_region.this.region}::document/AWS-StartSSHSession",
      "arn:aws:ssm:${data.aws_region.this.region}::document/AWS-StartPortForwardingSessionToRemoteHost",
    ]
  }
}
