import Mathlib

lemma convolution_in_Lr_of_Lp_Lq
  {p q r : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (hpq : 1 / p.toReal + 1 / q.toReal = 1 + 1 / r.toReal)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E p μ) (g : MeasureTheory.Lp E' q μ) :
  ∃ h : MeasureTheory.Lp F r μ,
    h =ᵐ[μ] (fun x => MeasureTheory.convolution (fun y => f y) (fun y => g y) L μ x) :=
by
  sorry
