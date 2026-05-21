import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma max_eq_left_iff_le' [LinearOrder α] {a b : α} : max a b = a ↔ b ≤ a := by
  sorry
