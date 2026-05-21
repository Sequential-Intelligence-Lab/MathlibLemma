import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma inf_eq_right_of_le' [SemilatticeInf α] {a b : α} (h : b ≤ a) : a ⊓ b = b := by
  sorry
