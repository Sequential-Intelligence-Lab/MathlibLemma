import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_sum_inl
    [Monoid M] [MulAction M α] [MulAction M β] (a : α) :
    MulAction.orbit M (Sum.inl a) =
      Sum.inl '' MulAction.orbit M a := by
  sorry
