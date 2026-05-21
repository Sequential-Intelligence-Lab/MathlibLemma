import Mathlib

lemma Lp.abs_eq_pos_add_negPart_ae {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    (fun x => |f x|) =ᵐ[μ]
      fun x => MeasureTheory.Lp.posPart f x + MeasureTheory.Lp.negPart f x := by
  sorry
