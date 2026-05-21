import Mathlib

lemma convolution_continuous_of_L1_Lp
  {p : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [TopologicalSpace G] [NormedAddCommGroup G] [NormedSpace 𝕜 G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ] [MeasureTheory.IsNegInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E 1 μ) (g : MeasureTheory.Lp E' p μ) :
  Continuous (fun x => MeasureTheory.convolution (fun y => f y) (fun y => g y) L μ x) :=
by
  sorry
