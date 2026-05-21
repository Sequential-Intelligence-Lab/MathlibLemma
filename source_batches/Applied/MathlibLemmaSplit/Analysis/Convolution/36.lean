import Mathlib

lemma posConvolution_continuous_of_L1
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  [TopologicalSpace E] [TopologicalSpace E'] [TopologicalSpace F]
  [MeasurableSpace ℝ]
  [OpensMeasurableSpace ℝ]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ) [MeasureTheory.SFinite ν]
  (hf : IntegrableOn f (Set.Ioi 0) ν) (hg : IntegrableOn g (Set.Ioi 0) ν) :
  Continuous (MeasureTheory.posConvolution f g L ν) :=
by
  sorry
