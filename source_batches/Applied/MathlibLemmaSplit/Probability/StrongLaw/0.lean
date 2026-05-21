
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_subset_preimage_Ioc {α} (f : α → ℝ) (A : ℝ) :
    {x | truncation f A x ≠ 0} ⊆ f ⁻¹' Set.Ioc (-A) A := by
  sorry
