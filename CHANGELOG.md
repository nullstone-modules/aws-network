# 0.8.1 (Dec 29, 2026)

* Set `default_tags` on the `aws` provider so every resource carries the workspace tags.
* Tagged the NAT gateway network interface so its public IPv4 charge is attributed to the workspace.

# 0.8.0 (Dec 16, 2026)

* Upgraded providers: `aws` to `6.75.0`, `ns` to `0.13.1`, `random` to `3.9.1`.
* Switched to `aws_tags` for proper resource attribution.
* Added `vpc_endpoints` to choose VPC endpoints by service, starting with `s3express`.

# 0.7.8 (May 17, 2024)

* Fixed configuration of private_ipv6_egress routes

# 0.7.7 (May 16, 2024)

* Fixed `.terraform.lock.hcl`.

# 0.7.6 (May 16, 2024)

* Upgraded Terraform providers.
* Added `Name` tag to VPC.
