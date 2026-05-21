import Mathlib

/-- If the action is ergodic and a set is invariant up to null sets, then its
indicator function is almost surely constant. -/
lemma ergodicSMul_indicator_invariant_ae_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, ((g • ·) ⁻¹' s) ∆ s ⊆ {x | x ∈ s}ᶜ) :
    ∃ c : ℝ, indicator s (fun _ => (1 : ℝ)) =ᵐ[μ] fun _ => c := by
  sorry
