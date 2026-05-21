import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_preimage_quot_mk
    [Group G] [MulAction G α] (a : α) :
    MulAction.orbit G (Quot.mk _ a) =
      Set.univ := by
  sorry
