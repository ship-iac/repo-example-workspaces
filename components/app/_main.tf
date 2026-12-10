// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "random_pet" "this" {
  keepers = {
    version = "m42g8h"
  }
}
output "name" {
  value = random_pet.this.id
}
