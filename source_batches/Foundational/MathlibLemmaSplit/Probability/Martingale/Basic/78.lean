import Mathlib

theorem Martingale.comp_power_supermartingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (p : ℝ)
    (hp : 0 < p ∧ p ≤ 1)
    (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => (f i ω)^p) ℱ μ := by
  sorry
