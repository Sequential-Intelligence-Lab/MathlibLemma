import Mathlib

lemma Lp.coeFn_inj_iff_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ f =ᵐ[μ] g := by
  sorry
