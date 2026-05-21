import Mathlib

/-- In an ergodic action, if a measurable function is invariant under a nontrivial
one-parameter subgroup of a topological group, then it is almost surely constant. -/
lemma ergodicSMul_ae_const_of_oneParamSubgroup_invariant
    {G α : Type*} [TopologicalSpace G] [MeasurableSpace α]
    [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (φ : ℝ → G) (hφ_hom : IsClosedMap φ)
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ t, f ∘ (fun x => φ t • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry
