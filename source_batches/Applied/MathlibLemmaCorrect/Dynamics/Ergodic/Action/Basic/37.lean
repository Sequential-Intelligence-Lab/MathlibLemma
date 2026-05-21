import Mathlib

/-- For an ergodic action, the only invariant element of `L^p` is a constant
function. -/
lemma ergodicSMul_Lp_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    (p : ℝ≥0∞) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_Lp : Memℒp f p μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry
