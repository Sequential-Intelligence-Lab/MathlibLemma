import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma sup_eq_right_of_le' [SemilatticeSup α] {a b : α} (h : a ≤ b) : a ⊔ b = b := by
  sorry
