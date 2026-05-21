import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.subsingleton_of_all_fixedPoints
    [Group G] [MulAction G α]
    (h : ∀ g a, g • a = a) :
    Subsingleton α := by
  sorry
