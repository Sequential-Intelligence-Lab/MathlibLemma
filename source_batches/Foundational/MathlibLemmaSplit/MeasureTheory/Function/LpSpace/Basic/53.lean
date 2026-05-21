import Mathlib

lemma Lp.posPart_add_negPart_ae_eq_abs {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f + MeasureTheory.Lp.negPart f =ᵐ[μ]
      fun x => |f x| := by
  sorry
