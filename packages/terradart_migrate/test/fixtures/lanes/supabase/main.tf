# Lane fixture: supabase. Never apply.

terraform {
  required_providers {
    supabase = {
      source  = "supabase/supabase"
      version = "1.13.0"
    }
  }
}

provider "supabase" {
  endpoint = "https://api.supabase.com"
}

resource "supabase_apikey" "server" {
  project_ref = "abcdefghijklmnopqrst"
  name        = "server"
  type        = "secret"
}
