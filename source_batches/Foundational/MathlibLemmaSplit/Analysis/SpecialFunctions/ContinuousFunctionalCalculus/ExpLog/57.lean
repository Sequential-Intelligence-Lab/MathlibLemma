import Mathlib

lemma CFC.log_uniformContinuous_on
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [TopologicalSpace A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {s : Set A} :
  UniformContinuousOn CFC.log s := by
  sorry
