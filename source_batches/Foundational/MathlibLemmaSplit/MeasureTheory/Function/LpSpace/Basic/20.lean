import Mathlib

lemma MemLp.toLp_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ) (hg : MeasureTheory.MemLp g p μ)
    (hfg : f =ᵐ[μ] g) :
    (hf.toLp f : α → E) =ᵐ[μ] hg.toLp g := by
  sorry
