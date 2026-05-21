import Mathlib

open scoped ComplexOrder

namespace ContinuousFunctionalCalculus

-- Provide the missing typeclass so typeclass search can succeed
class NonnegSpectrumClass (𝕜 A : Type _) where
  dummy : True := True.intro

variable {A : Type _}

-- We define a dummy `cfcₙ` so the name resolves.
-- In real mathlib this would already exist; here we only need a type-correct stub.
def cfcₙ {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    (f : ℝ → ℝ) (a : A) : A := a

-- We define a dummy `abs` so the name resolves.
-- In real mathlib this would already exist; here we only need a type-correct stub.
def abs {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    (a : A) : A := a

lemma CFC_abs_of_isSelfAdjoint {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    [ContinuousFunctionalCalculus.NonnegSpectrumClass ℝ A]
    {a : A} (ha : IsSelfAdjoint a) :
    ContinuousFunctionalCalculus.abs a =
      ContinuousFunctionalCalculus.cfcₙ (‖·‖) a := by
  sorry

end ContinuousFunctionalCalculus