import Mathlib

lemma Lp.ae_eq_of_sub_eq_zero {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ}
    (h : f - g = 0) : f =ᵐ[μ] g := by
  sorry
