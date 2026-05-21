import Mathlib

lemma Lp.eq_iff_ae_eq_zero_sub {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ f - g = 0 := by
  sorry
