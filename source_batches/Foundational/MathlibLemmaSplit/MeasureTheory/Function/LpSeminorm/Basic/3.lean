import Mathlib

lemma eLpNorm'_scale_exponent {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} (q : ℝ) (a : ℝ) :
    eLpNorm' f (a * q) μ = eLpNorm' (fun x => ‖f x‖ ^ a) q μ := by
  sorry
