import Mathlib

lemma eLpNormEssSup_sup {α E} [MeasurableSpace α] [ENormedAddMonoid E] [OrderBot E]
    {μ : Measure α} {f g : α → E} :
    eLpNormEssSup (fun x => sup (f x) (g x)) μ
      ≤ max (eLpNormEssSup f μ) (eLpNormEssSup g μ) := by
  sorry
