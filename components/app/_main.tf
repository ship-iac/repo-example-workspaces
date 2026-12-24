// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "random_pet" "this" {
  keepers = {
    version = "m45g1"
  }
}
output "name" {
  value = random_pet.this.id
}
