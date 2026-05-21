import Mathlib

theorem Martingale.comp_log_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hpos : ∀ i, f i >ᵐ[μ] 0) :
    Submartingale (fun i ω => Real.log (f i ω)) ℱ μ := by
  sorry
