// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "random_pet" "this" {
  keepers = {
    version = "m42g8c"
  }
}
output "name" {
  value = random_pet.this.id
}
