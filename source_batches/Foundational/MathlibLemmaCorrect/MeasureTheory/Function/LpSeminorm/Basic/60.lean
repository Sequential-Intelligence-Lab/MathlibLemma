import Mathlib

lemma eLpNormEssSup_const_mul {α E} [MeasurableSpace α] [NormedRing E] [NormedAlgebra ℝ E]
    [ENorm E] {μ : Measure α} {f : α → E} {c : ℝ} :
    eLpNormEssSup (fun x => (c : E) * f x) μ = |c| * eLpNormEssSup f μ := by
  sorry
