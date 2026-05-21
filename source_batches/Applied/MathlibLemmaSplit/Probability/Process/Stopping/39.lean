import Mathlib

-- 40. Stopped process preserves integrability under suitable bounds.
lemma integrable_stoppedProcess_bdd
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [Nonempty ι]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, Integrable (u i) μ)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  ∀ i, Integrable (MeasureTheory.stoppedProcess u τ i) μ := by
  sorry
