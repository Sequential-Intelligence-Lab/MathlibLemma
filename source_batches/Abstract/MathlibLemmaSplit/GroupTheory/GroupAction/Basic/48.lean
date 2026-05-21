import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_mono
    [Monoid M] [MulAction M α] :
    Set.OrdConnected (MulAction.fixedPoints M α) := by
  sorry
