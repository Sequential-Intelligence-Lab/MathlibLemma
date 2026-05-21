import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


noncomputable section

open scoped ComplexOrder

lemma CFC.abs_eq_sqrt_star_mul_self
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    [PartialOrder A] [StarOrderedRing A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonnegSpectrumClass ℝ A]
    (a : A) :
    CFC.abs a = CFC.sqrt (star a * a) := by
  have h1 : CFC.abs a = CFC.sqrt (a * star a) := by
    sorry
  have h2 : a * star a = star a * a := by
    sorry
  rw [h1]
  rw [h2]