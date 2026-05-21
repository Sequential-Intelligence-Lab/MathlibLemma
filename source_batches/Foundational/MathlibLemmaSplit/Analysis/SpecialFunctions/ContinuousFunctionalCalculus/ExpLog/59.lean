import Mathlib

lemma CFC.log_map_Cstar_subalgebra
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [CstarRing A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (S : CstarSubalgebra A) (a : S) :
  CFC.log (a : A) ∈ S := by
  sorry
