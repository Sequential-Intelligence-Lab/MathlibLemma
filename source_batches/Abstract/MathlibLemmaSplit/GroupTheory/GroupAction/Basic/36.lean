import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_sum_inr
    [Monoid M] [MulAction M α] [MulAction M β] (b : β) :
    MulAction.orbit M (Sum.inr b) =
      Sum.inr '' MulAction.orbit M b := by
  sorry
