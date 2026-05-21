import Mathlib

lemma convolution_symmetric_of_comm_and_even
  {𝕜 G E : Type*} [RCLike 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedSpace ℝ E]
  (μ : MeasureTheory.Measure G) [MeasureTheory.IsNegInvariant μ]
  (f g : G → 𝕜)
  (hf : ∀ x, f (-x) = f x) (hg : ∀ x, g (-x) = g x) :
  MeasureTheory.convolution f g (ContinuousLinearMap.mul 𝕜 𝕜) μ
    = MeasureTheory.convolution g f (ContinuousLinearMap.mul 𝕜 𝕜) μ :=
by
  sorry
