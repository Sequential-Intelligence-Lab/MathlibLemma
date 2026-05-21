import Mathlib

theorem Martingale.independentIncrements_zero_mean {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hadp : Adapted ℱ f)
    (hind : ∀ i j, i < j → IndepFun (f j - f i) (ℱ i).measurableSpace μ)
    (hmeanzero : ∀ i j, i < j → ∫ ω, (f j ω - f i ω) ∂μ = 0) :
    Martingale f ℱ μ := by
  sorry
