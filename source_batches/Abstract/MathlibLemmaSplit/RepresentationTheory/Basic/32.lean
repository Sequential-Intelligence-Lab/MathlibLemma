import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 33. Direct sum of trivial representations is trivial
lemma Representation.directSum_trivial
    {k G ι : Type*} [CommSemiring k] [Monoid G]
    (V : ι → Type*)
    [(i : ι) → AddCommMonoid (V i)]
    [(i : ι) → Module k (V i)] :
    Representation.directSum (ρ := fun i => Representation.trivial k G (V i))
    = Representation.trivial k G (⨁ i, V i) := by
  sorry
