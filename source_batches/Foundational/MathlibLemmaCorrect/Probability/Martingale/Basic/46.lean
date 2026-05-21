import Mathlib

theorem Martingale.bound_of_supermartingale_abs {Ω ι} [Preorder ι]
    [IsFiniteMeasure μ] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ)
    (hbound : ∀ i, Supermartingale (fun j ω => |f j ω|) ℱ μ) :
    True := by
  sorry
