import Mathlib

lemma Lp.sub_eq_zero_of_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ}
    (h : f =ᵐ[μ] g) : f - g = 0 := by
  sorry
