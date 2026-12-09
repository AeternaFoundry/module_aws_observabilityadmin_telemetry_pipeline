resource "aws_observabilityadmin_telemetry_pipeline" "observabilityadmin_telemetry_pipelines" {
  for_each = var.observabilityadmin_telemetry_pipelines

  name   = each.value.name
  region = each.value.region
  tags   = each.value.tags

  dynamic "configuration" {
    for_each = each.value.configuration != null ? each.value.configuration : []
    content {
      body = configuration.value.body
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

