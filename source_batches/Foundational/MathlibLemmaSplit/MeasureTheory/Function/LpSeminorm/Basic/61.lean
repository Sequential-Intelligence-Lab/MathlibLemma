import Mathlib

lemma eLpNorm_const_mul {α E} [MeasurableSpace α] [NormedRing E] [NormedAlgebra ℝ E]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {c : ℝ} :
    eLpNorm (fun x => (c : E) * f x) p μ = |c| * eLpNorm f p μ := by
  sorry
