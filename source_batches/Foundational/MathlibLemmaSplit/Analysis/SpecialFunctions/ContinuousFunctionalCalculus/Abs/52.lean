import Mathlib

lemma CFC.abs_spectrum_subset
    {𝕜 A} [RCLike 𝕜]
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A] [PartialOrder A]
    [StarOrderedRing A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [Module 𝕜 A] [IsScalarTower 𝕜 A A] [SMulCommClass 𝕜 A A]
    [NonUnitalContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonnegSpectrumClass ℝ A] [IsTopologicalRing A] [T2Space A]
    (a : A) :
    spectrum 𝕜 (CFC.abs a) ⊆ {z : 𝕜 | ∃ w ∈ spectrum 𝕜 a, z = ‖w‖} := by
  sorry
