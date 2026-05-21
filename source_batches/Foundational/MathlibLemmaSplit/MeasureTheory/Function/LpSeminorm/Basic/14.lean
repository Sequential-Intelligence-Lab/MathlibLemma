import Mathlib

lemma eLpNormEssSup_inf {α E} [MeasurableSpace α] [ENormedAddMonoid E] [OrderBot E]
    {μ : Measure α} {f g : α → E} :
    eLpNormEssSup (fun x => inf (f x) (g x)) μ
      ≤ max (eLpNormEssSup f μ) (eLpNormEssSup g μ) := by
  sorry
