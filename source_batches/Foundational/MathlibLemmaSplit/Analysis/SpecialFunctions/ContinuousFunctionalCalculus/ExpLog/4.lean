import Mathlib

lemma CFC.log_conj_selfAdjoint
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {u a : A} (hu : IsUnit u) (ha : IsSelfAdjoint a) :
  CFC.log (u * a * (↑(hu.unit)⁻¹)) =
    u * CFC.log a * (↑(hu.unit)⁻¹) := by
  sorry
