import Mathlib

-- 80. Stopped value is measurable w.r.t. original σ-algebra if τ is bounded by deterministic time.
lemma measurable_stoppedValue_of_bdd
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [Nonempty ι]
  [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  (N : ι) (hbd : ∀ ω, τ ω ≤ N)
  (hu : ∀ i, Measurable (u i)) :
  Measurable (MeasureTheory.stoppedValue u τ) := by
  sorry
