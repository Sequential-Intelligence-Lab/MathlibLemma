import Mathlib

/-- If the action is ergodic and an invariant measurable subset has positive
measure, then its orbit under the group covers almost all of the space. -/
lemma ergodicSMul_invariant_set_orbit_conull
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, g • s =ᵐ[μ] s)
    (hs_pos : 0 < μ s) :
    μ (⋃ g : G, g • s)ᶜ = 0 := by
  sorry
