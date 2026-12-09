variable "servicecatalog_portfolio_lookup" {
  description = <<EOT
Map of servicecatalog_portfolio_lookup, attributes below
Required:
    - id
Optional:
    - accept_language
    - region
    - tags
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    id              = string
    accept_language = optional(string)
    region          = optional(string)
    tags            = optional(map(string))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_portfolio_lookup : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
}

