import Mathlib

lemma eLpNormEssSup_limSup_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : ℕ → α → E} :
    eLpNormEssSup (fun x => limsup (fun n => f n x) atTop) μ
      ≤ limsup (fun n => eLpNormEssSup (f n) μ) atTop := by
  sorry
