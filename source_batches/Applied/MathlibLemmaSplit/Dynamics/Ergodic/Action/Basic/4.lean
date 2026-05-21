import Mathlib

/-- Under an ergodic action, an indicator function of an a.e.-invariant set has
almost surely constant value. -/
lemma ergodicSMul_indicator_ae_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    ∃ c : ℝ, (indicator (fun x => x ∈ s) (fun _ => (1 : ℝ))) =ᵐ[μ] fun _ => c := by
  sorry
