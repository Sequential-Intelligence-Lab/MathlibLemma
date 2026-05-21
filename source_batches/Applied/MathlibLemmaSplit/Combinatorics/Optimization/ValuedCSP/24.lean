import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma zsmul_lt_zsmul_iff_of_neg [LinearOrderedAddCommGroup α]
    {z : ℤ} (hz : z < 0) {a b : α} :
    z • a < z • b ↔ b < a := by
  sorry
