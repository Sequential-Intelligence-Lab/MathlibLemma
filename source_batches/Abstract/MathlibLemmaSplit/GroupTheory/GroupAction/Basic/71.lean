import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.nonempty_fixedPoints_orbits_nontrivial
    [Group G] [MulAction G α]
    (h : ∀ a : α, (MulAction.orbit G a).Nonempty) :
    Nonempty (MulAction.fixedPoints G α) ∨ Nontrivial G := by
  sorry
