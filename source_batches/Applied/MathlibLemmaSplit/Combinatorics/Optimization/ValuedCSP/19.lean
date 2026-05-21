import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma nsmul_le_nsmul_iff_of_nonneg [CanonicallyOrderedAddMonoid α]
    {n : ℕ} (hn : 0 < n) {a b : α} :
    n • a ≤ n • b ↔ a ≤ b := by
  sorry
