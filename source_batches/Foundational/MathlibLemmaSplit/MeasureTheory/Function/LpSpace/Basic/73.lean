import Mathlib

lemma Lp.integrable_of_memLp_one
    {α E : Type*} {m : MeasurableSpace α}
    {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E 1 μ) :
    Integrable f μ := by
  sorry
