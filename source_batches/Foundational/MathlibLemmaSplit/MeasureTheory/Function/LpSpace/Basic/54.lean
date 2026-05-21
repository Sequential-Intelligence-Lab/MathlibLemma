import Mathlib

lemma Lp.posPart_ae_eq_max {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f =ᵐ[μ] fun x => max (f x) 0 := by
  sorry
