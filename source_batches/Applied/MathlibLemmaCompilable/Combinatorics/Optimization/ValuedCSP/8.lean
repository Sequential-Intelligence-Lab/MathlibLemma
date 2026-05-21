import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma inf_eq_left_of_le' [SemilatticeInf α] {a b : α} (h : a ≤ b) : a ⊓ b = a := by
  sorry
