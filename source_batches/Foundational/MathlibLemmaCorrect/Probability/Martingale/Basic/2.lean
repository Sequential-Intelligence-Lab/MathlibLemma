import Mathlib

theorem Martingale.comp_tendsto {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → F} (hlin : ContinuousLinearMap ℝ E F)
    (hφ : φ = hlin) :
    Martingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry
