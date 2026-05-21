import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 78. Determinant of wedge power induced map equals determinant to power of binomial coefficient
lemma LinearMap.det_wedgePower
    {R} [CommRing R]
    {V : Type*} [AddCommGroup V] [Module R V]
    [FiniteDimensional R V]
    (f : V →ₗ[R] V) (k : ℕ) :
    LinearMap.det (ExteriorAlgebra.liftAlternatingMap R k
      (fun v => ?m)) =
      (LinearMap.det f) ^ Nat.choose (FiniteDimensional.finrank R V) k := by
  sorry
