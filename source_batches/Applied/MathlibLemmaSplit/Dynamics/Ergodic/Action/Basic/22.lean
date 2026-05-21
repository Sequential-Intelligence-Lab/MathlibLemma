import Mathlib

/-- If a measurable function is invariant under a dense subgroup action that is
ergodic, then it is almost surely constant. -/
lemma ergodicSMul_ae_const_of_dense_subgroup_invariant
    {G α : Type*} [Group G] [MulAction G α] [TopologicalSpace G]
    [TopologicalSpace α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : Subgroup G) (hH_dense : Dense (H : Set G))
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ h : H, f ∘ (fun x => (h : G) • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry
