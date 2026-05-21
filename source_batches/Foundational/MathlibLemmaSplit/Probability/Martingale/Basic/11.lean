import Mathlib

theorem Martingale.condExp_le_of_supermartingale {Ω ι} [Preorder ι] [LE ℝ]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ) {i j} (hij : i ≤ j) :
    μ[f j|ℱ i] ≤ᵐ[μ] μ[f i|ℱ i] := by
  sorry
