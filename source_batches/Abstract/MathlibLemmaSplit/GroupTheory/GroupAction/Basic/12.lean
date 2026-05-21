import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_eq_top_iff_subsingleton [Group G] [MulAction G α] :
    (∀ a : α, MulAction.stabilizer G a = ⊤) ↔ Subsingleton α := by
  sorry
