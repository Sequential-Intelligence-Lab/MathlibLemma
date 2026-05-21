import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma max_eq_right_iff_le' [LinearOrder α] {a b : α} : max a b = b ↔ a ≤ b := by
  sorry
