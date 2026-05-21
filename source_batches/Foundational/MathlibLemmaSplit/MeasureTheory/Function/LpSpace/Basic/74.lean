import Mathlib

lemma Lp.integrable_of_memLp_exponent_one
    {α E : Type*} {m : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] {p : ℝ≥0∞} (hp : p = 1)
    (f : MeasureTheory.Lp E p μ) : Integrable f μ := by
  sorry
