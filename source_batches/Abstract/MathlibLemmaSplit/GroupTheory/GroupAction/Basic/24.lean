import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_congr
    [Group G] [MulAction G α] [MulAction G β]
    (f : α ≃ β) (hf : ∀ g a, f (g • a) = g • f a) (a : α) :
    MulAction.stabilizer G (f a) = MulAction.stabilizer G a := by
  sorry
