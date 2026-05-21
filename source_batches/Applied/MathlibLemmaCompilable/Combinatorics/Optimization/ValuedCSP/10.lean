import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma sup_eq_left_of_le' [SemilatticeSup α] {a b : α} (h : b ≤ a) : a ⊔ b = a := by
  sorry
