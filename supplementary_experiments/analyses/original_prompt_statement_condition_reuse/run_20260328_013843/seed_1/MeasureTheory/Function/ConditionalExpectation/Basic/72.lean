import Mathlib

open scoped MeasureTheory

open MeasureTheory

lemma condExp_of_measurableSet_eq_prob {α} {m : MeasurableSpace α}
    (μ : Measure α) [IsProbabilityMeasure μ]
    (s : Set α) (hs : MeasurableSet s) :
    MeasureTheory.condexp (⊥ : MeasurableSpace α) μ
        (s.indicator (fun _ : α => (1 : ℝ))) =
      fun _ : α => μ.real s := by
  sorry