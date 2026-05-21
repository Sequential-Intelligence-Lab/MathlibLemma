import Mathlib

theorem Martingale.stoppedValue_supermartingale {Ω ι} [Preorder ι] [OrderBot ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [NormedAddCommGroup ℝ] [NormedSpace ℝ ℝ] [CompleteSpace ℝ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ)
    {τ : Ω → ι} (hτ : IsStoppingTime ℱ τ) (hbounded : ∀ ω, τ ω ≤ ⊥) :
    Supermartingale (fun i => stoppedValue f τ) ℱ μ := by
  sorry
