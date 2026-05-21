import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_subset_iff [Monoid M] [MulAction M α] {a b : α} :
    MulAction.orbit M a ⊆ MulAction.orbit M b ↔
      ∃ g : M, g • a ∈ MulAction.orbit M b := by
  sorry
