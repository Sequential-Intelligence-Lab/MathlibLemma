import Mathlib

theorem Martingale.comp_indicator_predictable {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (s : ι → Set Ω)
    (hs : ∀ i, MeasurableSet[ℱ i] (s i)) :
    Martingale (fun i ω => (s i).indicator (f i) ω) ℱ μ := by
  sorry
