import Mathlib

-- 88. Optional sampling for L²-martingales implies L²-boundedness of stopped values.
lemma memLp2_stoppedValue_martingale
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι] [Nonempty ι]
  (filt : Filtration ι m)
  (u : ι → Ω → ℝ)
  (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  MemLp (MeasureTheory.stoppedValue u τ) 2 μ := by
  sorry
