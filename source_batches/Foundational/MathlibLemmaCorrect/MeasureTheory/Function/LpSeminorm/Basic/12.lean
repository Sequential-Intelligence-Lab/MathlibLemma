import Mathlib

lemma eLpNormEssSup_union {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNormEssSup (fun x => if x ∈ s ∪ t then f x else 0) μ
      ≤ max (eLpNormEssSup (fun x => if x ∈ s then f x else 0) μ)
             (eLpNormEssSup (fun x => if x ∈ t then f x else 0) μ) := by
  sorry
