import Mathlib

lemma Lp.negPart_ae_eq_max_neg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.negPart f =ᵐ[μ] fun x => max (-f x) 0 := by
  sorry
