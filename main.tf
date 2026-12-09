resource "aws_inspector2_enabler" "inspector2_enablers" {
  for_each = var.inspector2_enablers

  account_ids    = each.value.account_ids
  resource_types = each.value.resource_types
  region         = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

