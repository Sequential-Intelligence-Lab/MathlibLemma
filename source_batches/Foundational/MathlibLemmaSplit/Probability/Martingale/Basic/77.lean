import Mathlib

theorem Martingale.comp_power_submartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (p : ℝ)
    (hp : 1 ≤ p)
    (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => (f i ω)^p) ℱ μ := by
  sorry
