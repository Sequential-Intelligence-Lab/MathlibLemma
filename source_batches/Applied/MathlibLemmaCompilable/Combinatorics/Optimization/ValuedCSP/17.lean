import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma min_eq_right_iff_le' [LinearOrder α] {a b : α} : min a b = b ↔ b ≤ a := by
  sorry

/-! ### Additive structures / `nsmul` / `zsmul` -/
