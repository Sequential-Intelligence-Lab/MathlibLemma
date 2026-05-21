import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.card_fixedPoints_le_card [Group G] [MulAction G α]
    [Fintype α] :
    Fintype.card (MulAction.fixedPoints G α) ≤ Fintype.card α := by
  sorry
