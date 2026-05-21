import Mathlib

/-- If an action is ergodic and the measure is σ-finite, then for every invariant
integrable function the integral over every invariant set is proportional to the
measure of the set. -/
lemma ergodicSMul_integral_on_invariant_proportional
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [SigmaFinite μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, (g • ·) ⁻¹' s =ᵐ[μ] s) :
    ∫ x in s, f x ∂μ =
      (μ s / μ univ) * ∫ x, f x ∂μ := by
  sorry
