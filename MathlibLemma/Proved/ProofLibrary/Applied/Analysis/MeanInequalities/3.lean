import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.geom_mean_mono_weighted
    {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    {x y : ι → ℝ} (hw : ∀ i ∈ s, 0 ≤ w i)
    (hwsum : ∑ i ∈ s, w i = 1)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∏ i ∈ s, x i ^ w i ≤ ∏ i ∈ s, y i ^ w i := by 
  have h1 : ∀ i ∈ s, x i ^ w i ≤ y i ^ w i := by
    intro i hi
    have hx_nonneg : 0 ≤ x i := hx i hi
    have hy_nonneg : 0 ≤ y i := hy i hi
    have h_le : x i ≤ y i := hxy i hi
    have hw_nonneg : 0 ≤ w i := hw i hi
    apply Real.rpow_le_rpow
    all_goals linarith
  have h3 : ∏ i ∈ s, x i ^ w i ≤ ∏ i ∈ s, y i ^ w i := by
    apply Finset.prod_le_prod
    · -- Show that for all i, 0 ≤ x i ^ w i
      intro i hi
      have hx_nonneg : 0 ≤ x i := hx i hi
      have hw_nonneg : 0 ≤ w i := hw i hi
      positivity
    · -- Show that for all i, x i ^ w i ≤ y i ^ w i
      intro i hi
      exact h1 i hi
  exact h3
