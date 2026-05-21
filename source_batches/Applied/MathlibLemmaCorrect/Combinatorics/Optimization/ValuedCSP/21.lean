import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma zsmul_le_zsmul_iff_of_pos [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : 0 < z) {a b : α} :
    z • a ≤ z • b ↔ a ≤ b := by
  sorry
