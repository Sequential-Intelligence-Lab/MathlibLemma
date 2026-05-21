import Mathlib

open MeasureTheory

/-- In an ergodic action, if a measurable function is invariant under a nontrivial
finite subgroup, then it is a.e. constant on each orbit.

This is just a statement stub; it is not proved here. -/
lemma ergodicSMul_invariant_under_finite_subgroup
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : Subgroup G) [Fintype H]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ h : H,
      f ∘ (fun x => (h : G) • x) =ᵐ[μ] f) :
    True := by
  sorry