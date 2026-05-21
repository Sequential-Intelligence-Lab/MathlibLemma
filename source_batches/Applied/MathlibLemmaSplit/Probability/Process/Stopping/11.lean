import Mathlib

-- 12. Measurability of the hitting time of a closed set for a cadlag adapted process.
lemma hittingTime_closed_isStoppingTime
  {Ω β ι : Type*} {m : MeasurableSpace Ω}
  [TopologicalSpace β] [MetricSpace β]
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  (f : Filtration ι m) (u : ι → Ω → β)
  (hu : Adapted f u)
  (hu_cadlag : ∀ ω, MeasureTheory.aeStronglyMeasurable (fun i => u i ω) := by infer_instance)
  (K : Set β) (hK : IsClosed K) :
  MeasureTheory.IsStoppingTime f
    (fun ω => sInf {t : WithTop ι | (τ : WithTop ι) = t ∧ u (t.untopA) ω ∈ K}) := by
  sorry
