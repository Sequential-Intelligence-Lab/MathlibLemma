import Mathlib

open MeasureTheory

lemma gronwallBound_ae_stronglyMeasurable
    {δ K ε : ℝ} :
    AEStronglyMeasurable (fun x : ℝ => gronwallBound δ K ε x)
      (MeasureTheory.volume : Measure ℝ) := by
  by_cases hK : K = 0
  · simp [gronwallBound, hK]
    have hmeas : Measurable (fun x : ℝ => δ + ε * x) := by
      exact measurable_const.add (measurable_const.mul measurable_id)
    exact (Measurable.stronglyMeasurable hmeas).aestronglyMeasurable
  · simp [gronwallBound, hK]
    have hKx : Measurable (fun x : ℝ => K * x) := by
      exact measurable_const.mul measurable_id
    have hexp : Measurable (fun x : ℝ => Real.exp (K * x)) := by
      simpa using (Real.measurable_exp.comp hKx)
    have hmeas :
        Measurable (fun x : ℝ => δ * Real.exp (K * x) + ε / K * (Real.exp (K * x) - 1)) := by
      exact (measurable_const.mul hexp).add
        (measurable_const.mul (hexp.sub measurable_const))
    exact (Measurable.stronglyMeasurable hmeas).aestronglyMeasurable
