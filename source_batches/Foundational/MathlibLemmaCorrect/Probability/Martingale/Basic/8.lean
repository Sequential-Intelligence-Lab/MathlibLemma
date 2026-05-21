import Mathlib

theorem Martingale.integrable_sup_norm (Ω E ι) [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {m0 : MeasurableSpace Ω} (μ : Measure Ω)
    {ℱ : Filtration ι m0} {f : ι → Ω → E} (hf : Martingale f ℱ μ)
    [IsFiniteMeasure μ] (hfin : ∀ i, Integrable (fun ω => ‖f i ω‖) μ) :
    ∀ i, Integrable (fun ω => ‖f i ω‖) μ := by
  sorry
