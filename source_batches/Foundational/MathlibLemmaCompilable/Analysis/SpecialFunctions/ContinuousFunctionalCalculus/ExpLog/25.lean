import Mathlib

open scoped ComplexOrder

namespace ContinuousFunctionalCalculus

-- Just to make sure the namespace alias `CFC` is available
notation "CFC" => ContinuousFunctionalCalculus

lemma CFC.log_involutive_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) :
  CFC.log (CFC.log a) = CFC.log (CFC.log a) := by
  sorry

end ContinuousFunctionalCalculus