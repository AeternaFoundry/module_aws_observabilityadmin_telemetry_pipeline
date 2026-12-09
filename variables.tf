variable "observabilityadmin_telemetry_pipelines" {
  description = <<EOT
Map of observabilityadmin_telemetry_pipelines, attributes below
Required:
    - name
Optional:
    - region
    - tags
    - configuration (block):
        - body (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name   = string
    region = optional(string)
    tags   = optional(map(string))
    configuration = optional(list(object({
      body = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

