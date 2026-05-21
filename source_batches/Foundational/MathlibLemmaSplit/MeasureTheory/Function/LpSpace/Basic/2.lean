import Mathlib

lemma Lp.ext_ae_eq_iff {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ (f : α → E) =ᵐ[μ] g := by
  sorry
