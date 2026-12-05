resource "cloudflare_turnstile_widget" "this" {
  for_each = local.turnstile_hosts

  account_id = data.cloudflare_zone.this[each.value].account.id
  name       = each.key
  domains    = [each.key]
  mode       = "managed"
}

output "turnstile_site_keys" {
  description = "TURNSTILE_SITE_KEY for each host with turnstile: true (public)"
  value       = { for host, w in cloudflare_turnstile_widget.this : host => w.sitekey }
}
