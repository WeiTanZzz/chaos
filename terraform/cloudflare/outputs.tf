output "records" {
  description = "Managed A records as fqdn => IPv4 address."
  value       = { for record in cloudflare_dns_record.a : record.name => record.content }
}

output "r2_buckets" {
  description = "Managed R2 bucket names."
  value       = [for bucket in cloudflare_r2_bucket.this : bucket.name]
}
