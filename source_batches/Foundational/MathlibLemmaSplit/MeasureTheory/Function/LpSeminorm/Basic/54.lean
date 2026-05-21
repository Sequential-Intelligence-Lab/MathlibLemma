import Mathlib

lemma eLpNormEssSup_liminf_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : ℕ → α → E} :
    eLpNormEssSup (fun x => liminf (fun n => f n x) atTop) μ
      ≤ liminf (fun n => eLpNormEssSup (f n) μ) atTop := by
  sorry
