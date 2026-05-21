import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_sum
    [Monoid M] [MulAction M α] [MulAction M β] :
    MulAction.fixedPoints M (Sum α β) =
      (Sum.inl '' MulAction.fixedPoints M α) ∪
      (Sum.inr '' MulAction.fixedPoints M β) := by
  sorry

/-! ### Quotients and orbit relations -/
