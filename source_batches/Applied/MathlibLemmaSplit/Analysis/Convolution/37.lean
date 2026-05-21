import Mathlib

lemma posConvolution_support_subset_Ioi
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ) :
  support (MeasureTheory.posConvolution f g L ν) ⊆ Set.Ioi (0 : ℝ) :=
by
  sorry
