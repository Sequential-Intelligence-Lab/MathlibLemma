import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g • a) = g • f a) :
    MulAction.fixedPoints G β = f '' MulAction.fixedPoints G α := by
  sorry
