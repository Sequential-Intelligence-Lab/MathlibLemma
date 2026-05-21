import Mathlib

open scoped ComplexOrder

namespace CFC

lemma exp_real_algebraMap
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  algebraMap ℝ A (Real.exp r) = algebraMap ℝ A r := by
  sorry

end CFC