import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma AddAction.fixedPoints_sum
    [AddMonoid G] [AddAction G α] [AddAction G β] :
    AddAction.fixedPoints G (Sum α β) =
      (Sum.inl '' AddAction.fixedPoints G α) ∪
      (Sum.inr '' AddAction.fixedPoints G β) := by
  sorry
