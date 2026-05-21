import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_inter
    [Group G] [MulAction G α] (s t : Set α) :
    MulAction.stabilizer G (s ∩ t) ≥
      MulAction.stabilizer G s ⊓ MulAction.stabilizer G t := by
  sorry
