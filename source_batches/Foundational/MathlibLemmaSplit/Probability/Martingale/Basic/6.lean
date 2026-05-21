import Mathlib

theorem Martingale.comp_convexFunction {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) {φ : ℝ → ℝ} (hφ : ConvexOn ℝ (Set.univ) φ)
    (hφ_mono : MonotoneOn φ Set.univ)
    (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry
