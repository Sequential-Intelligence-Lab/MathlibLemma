import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma bot_lt_iff_ne_bot [Preorder α] [OrderBot α] {a : α} : ⊥ < a ↔ a ≠ ⊥ := by
  sorry
