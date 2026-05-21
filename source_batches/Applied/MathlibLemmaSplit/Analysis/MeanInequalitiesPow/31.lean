import Mathlib

lemma Real.Lp_norm_le_Lq_norm {μ : MeasureTheory.Measure α}
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q)
    {f : α → ℝ} (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.Lp.normLemmata.normLp μ f q ≤
      MeasureTheory.Lp.normLemmata.normLp μ f p := by
  sorry
