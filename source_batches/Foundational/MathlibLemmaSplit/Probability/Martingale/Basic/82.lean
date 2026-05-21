import Mathlib

theorem Submartingale.comp_indicator_predictable {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Submartingale f ℱ μ) (s : ι → Set Ω)
    (hs : ∀ i, MeasurableSet[ℱ i] (s i)) :
    Submartingale (fun i ω => (s i).indicator (f i) ω) ℱ μ := by
  sorry
