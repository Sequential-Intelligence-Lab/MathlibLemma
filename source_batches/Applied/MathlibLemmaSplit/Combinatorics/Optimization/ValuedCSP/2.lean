import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma lt_of_lt_of_ne [Preorder α] {a b c : α} (h₁ : a < b) (hne : b ≠ c) (h₂ : b ≤ c) : a < c := by
  sorry
