import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.subsingleton_iff_orbit_subsingleton [Monoid M] [MulAction M α] :
    Subsingleton α ↔ ∀ a : α, (MulAction.orbit M a).Subsingleton := by
  sorry
