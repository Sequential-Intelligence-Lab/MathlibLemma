import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_eq_iff [Monoid M] [MulAction M α] {a b : α} :
    MulAction.orbit M a = MulAction.orbit M b ↔
      (a ∈ MulAction.orbit M b ∧ b ∈ MulAction.orbit M a) := by
  sorry
