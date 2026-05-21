import Mathlib

lemma MemLp.toLp_add_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ) (hg : MeasureTheory.MemLp g p μ) :
    (hf.add hg).toLp (f + g) =ᵐ[μ] hf.toLp f + hg.toLp g := by
  sorry
