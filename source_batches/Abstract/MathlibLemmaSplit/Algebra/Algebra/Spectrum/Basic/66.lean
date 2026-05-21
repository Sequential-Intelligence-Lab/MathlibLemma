import Mathlib

lemma spectrum.card_le_dim
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [FiniteDimensional R A]
    (a : A) :
    (spectrum R a).toFinite.toFinset.card ≤ FiniteDimensional.finrank R A := by
  sorry
