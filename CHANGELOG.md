# 0.10.0 (Dec 14, 2026)
* Switched `adminer` from an IAM user with access keys to an IAM role assumable by the Nullstone agent. The output is now `{ role_arn, session_duration }` and no longer sensitive.
* Upgrading destroys the `adminer-*` IAM user and its access key.
* Fixed the SSM document ARNs in the `adminer` policy to use the instance's region instead of `us-east-1`.

# 0.9.1 (Sep 21, 2026)
* Tagged the instance root EBS volume with the workspace tags. Provider `default_tags` only reach the volume at instance creation.

# 0.9.0 (Jun 19, 2026)
* Upgraded `nullstone-io/ns` provider to `~> 0.11.0`.
* Used `aws_tags` from `data.ns_workspace` to tag all resources via provider `default_tags`.

# 0.8.2 (Mar 05, 2026)
* Upgrade to latest ns terraform provider to improve env var interpolation

# 0.8.1 (Sep 26, 2025)
* Fixed lockfile.

# 0.8.0 (Sep 22, 2025)
* Upgraded terraform providers.

# 0.7.0 (Jun 04, 2025)
* Upgraded Ubuntu AMI to 24.04 LTS.

# 0.6.10 (Apr 15, 2025)
* Allowed ports 80, 443 outbound so that users can install Linux packages.

# 0.6.9 (Mar 24, 2025)
* Revert support for multiple SSH keys to refine workflow. 

# 0.6.8 (Mar 17, 2025)
* Set var.ssh_public_keys default to [].

# 0.6.7 (Mar 13, 2025)
* Added support for multiple SSH keys.

# 0.6.6 (Aug 23, 2024)
* Use aws v5.63.0.

# 0.6.5 (Aug 23, 2024)
* Upgraded terraform modules.

# 0.6.4 (Aug 23, 2024)
* Added terraform lockfile.

# 0.6.3 (Mar 06, 2024)
* Added variable for configuring instance_type.

# 0.6.2 (Feb 06, 2024)
* Enable port forwarding through `adminer`.

# 0.6.1 (Jan 03, 2024)
* Update description for `var.ssh_public_key`.

# 0.6.0 (Oct 06, 2023)
* Updated AMI to resolve deprecated AMI.

# 0.5.0 (Aug 08, 2023)
* Initial release.
