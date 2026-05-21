import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem CFC.abs_mul_commute
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    {a b : A} (h : IsStarNormal a) (h2 : Commute a b) :
    CFC.abs (a * b) = CFC.abs (b * a) := by
  have h_eq : a * b = b * a := by
    exact h2.eq
  rw [h_eq]
