import Mathlib

lemma CFC.abs_quasispectrum_subset
    {𝕜 A} [RCLike 𝕜]
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A] [PartialOrder A]
    [StarOrderedRing A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [Module 𝕜 A] [IsScalarTower 𝕜 A A] [SMulCommClass 𝕜 A A]
    [NonUnitalContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [NonnegSpectrumClass ℝ A] [IsTopologicalRing A] [T2Space A]
    (a : A) :
    quasispectrum 𝕜 (CFC.abs a) ⊆
      {z : 𝕜 | ∃ w ∈ quasispectrum 𝕜 a, z = ‖w‖} := by
  sorry
