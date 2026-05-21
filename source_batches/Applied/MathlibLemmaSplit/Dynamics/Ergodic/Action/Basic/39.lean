import Mathlib

/-- Under ergodicity, if a measure is invariant and finite on compact sets,
then recurrent points form a full measure subset. -/
lemma ergodicSMul_recurrence_fullMeasure
    {G α : Type*} [Group G] [MulAction G α]
    [TopologicalSpace α] [MeasurableSpace α] (μ : Measure α)
    [LocallyFiniteMeasure μ] [ErgodicSMul G α μ]
    (h_meas : ∀ g : G, Measurable (fun x : α => g • x)) :
    μ {x | ∀ U ∈ 𝓝 x, (∃ g ≠ (1 : G), g • x ∈ U)}ᶜ = 0 := by
  sorry
