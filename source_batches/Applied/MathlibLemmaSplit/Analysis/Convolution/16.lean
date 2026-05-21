import Mathlib

lemma convolution_hasCompactSupport_of_both
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] [T1Space G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [BorelSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  {f : G → E} {g : G → E'}
  (hf : HasCompactSupport f) (hg : HasCompactSupport g) :
  HasCompactSupport (MeasureTheory.convolution f g L μ) :=
by
  sorry
