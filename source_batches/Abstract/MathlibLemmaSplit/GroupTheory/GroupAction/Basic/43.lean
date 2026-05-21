import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_subset_centralizer
    [Group G] [MulAction G G] [Mul G] (a : G) :
    MulAction.stabilizer G a ≤ Subgroup.centralizer G {a} := by
  sorry
