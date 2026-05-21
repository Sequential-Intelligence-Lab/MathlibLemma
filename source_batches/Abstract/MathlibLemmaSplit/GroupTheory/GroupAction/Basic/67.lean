import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma smul_set_inter
    [Monoid M] [Mul α] [MulAction M α] (g : M) (s t : Set α) :
    g • (s ∩ t) = (g • s) ∩ (g • t) := by
  sorry
