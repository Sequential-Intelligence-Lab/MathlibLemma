import Mathlib

lemma Lp.coeFn_injective {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] :
    Function.Injective (fun f : MeasureTheory.Lp E p μ => (f : α → E)) := by
  sorry
