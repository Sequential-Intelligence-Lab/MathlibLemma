import Mathlib

-- 47. Suprema over stopping times for pathwise sup is measurable.
lemma measurable_sup_stoppedValue
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι]
  [TopologicalSpace β] [OrderClosedTopology β]
  (u : ι → Ω → β)
  (T : Set (Ω → WithTop ι))
  (hT : ∀ τ ∈ T, Measurable τ)
  (ht : T.Nonempty) :
  Measurable fun ω => sSup (Set.image (fun τ => MeasureTheory.stoppedValue u τ ω) T) := by
  sorry
