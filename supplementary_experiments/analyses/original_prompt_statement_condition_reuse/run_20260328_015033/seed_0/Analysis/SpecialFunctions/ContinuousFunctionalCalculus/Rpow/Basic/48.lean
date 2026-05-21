import Mathlib

lemma CFC.sqrt_eq_self_of_idempotent {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarSemiring A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A}
  (ha : 0 ≤ a) (hId : a * a = a) :
    CFC.sqrt a = a := by
  sorry