import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma lt_of_eq_of_lt' [Preorder α] {a b c : α} (h₁ : a = b) (h₂ : b < c) : a < c := by
  sorry
