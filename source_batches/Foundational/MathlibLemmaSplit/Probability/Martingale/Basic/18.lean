import Mathlib

theorem Martingale.stoppedValue_martingale {Ω E ι} [Preorder ι] [OrderBot ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E} (hf : Martingale f ℱ μ)
    {τ : Ω → ι} (hτ : IsStoppingTime ℱ τ)
    (hbounded : ∀ ω, τ ω ≤ ⊥) :
    Martingale (fun i => stoppedValue f τ) ℱ μ := by
  sorry
