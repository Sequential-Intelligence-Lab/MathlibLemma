import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 60. Characterization of trivial representation via scalar action
lemma Representation.trivial_iff_smul
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    (ρ = Representation.trivial k G V)
    ↔ ∀ g v, ρ g v = v := by
  constructor
  · intro h g v
    -- Rewrite ρ as the trivial representation and simplify its action
    simpa [h, Representation.trivial]
  · intro h
    -- Use extensionality on representations
    ext g v
    -- Both sides are equal to v, by h and the definition of the trivial rep
    simpa [Representation.trivial] using h g v