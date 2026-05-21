import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_subset_normalizer
    [Group G] [MulAction G (Set α)] (s : Set α) :
    MulAction.stabilizer G s ≤ Subgroup.normalizer {g : G | g • s = s} := by
  sorry
