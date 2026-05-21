import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem CFC.exp_strictlyPositive_real
  {A : Type*} [NormedRing A] [StarRing A]
  [PartialOrder A] [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) (expA : A) :
  IsStrictlyPositive expA := by
  sorry