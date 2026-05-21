import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.geom_mean_le_arith_mean_of_sum_eq_one
    {ι : Type _} (s : Finset ι)
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i)
    (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = (1 : ℝ))
    (hz : ∀ i ∈ s, 0 < z i)
    (hsum : ∑ i ∈ s, w i * z i = (1 : ℝ)) :
    ∏ i ∈ s, z i ^ (w i) ≤ (1 : ℝ) := by
  have h_log_sum_le_zero : ∑ i ∈ s, w i * Real.log (z i) ≤ 0 := by
    have h1 : ∑ i ∈ s, w i * Real.log (z i) ≤ ∑ i ∈ s, w i * (z i - 1) := by
      apply Finset.sum_le_sum
      intro i hi
      have h2 : 0 ≤ w i := hw i hi
      have h3 : 0 < z i := hz i hi
      have h4 : Real.log (z i) ≤ z i - 1 := by
        have h5 : Real.log (z i) ≤ z i - 1 := by
          linarith [Real.log_le_sub_one_of_pos h3]
        exact h5
      have h6 : w i * Real.log (z i) ≤ w i * (z i - 1) := by
        nlinarith
      exact h6
    have h7 : ∑ i ∈ s, w i * (z i - 1) = 0 := by
      calc
        _ = ∑ i ∈ s, (w i * z i - w i) := by
          apply Finset.sum_congr rfl
          intro i hi
          ring
        _ = (∑ i ∈ s, w i * z i) - ∑ i ∈ s, w i := by
          rw [Finset.sum_sub_distrib]
        _ = 1 - 1 := by
          rw [hsum, hw']
        _ = 0 := by norm_num
    linarith
  
  have h_prod_eq_exp_sum : ∏ i ∈ s, z i ^ (w i) = Real.exp (∑ i ∈ s, w i * Real.log (z i)) := by
    calc
      ∏ i ∈ s, z i ^ (w i) = ∏ i ∈ s, Real.exp (w i * Real.log (z i)) := by
        apply Finset.prod_congr rfl
        intro i hi
        have h1 : 0 < z i := hz i hi
        have h2 : z i ^ (w i) = Real.exp (w i * Real.log (z i)) := by
          rw [Real.rpow_def_of_pos h1]
          <;> ring_nf
          <;> field_simp [Real.exp_log]
          <;> ring_nf
        rw [h2]
      _ = Real.exp (∑ i ∈ s, w i * Real.log (z i)) := by
        rw [Real.exp_sum]
        <;>
        simp [Finset.prod_const]
        <;>
        ring_nf
        <;>
        field_simp [Real.exp_log]
        <;>
        linarith
  
  have h_final : ∏ i ∈ s, z i ^ (w i) ≤ 1 := by
    rw [h_prod_eq_exp_sum]
    have h₁ : Real.exp (∑ i ∈ s, w i * Real.log (z i)) ≤ Real.exp 0 := by
      apply Real.exp_le_exp.mpr
      linarith
    have h₂ : Real.exp 0 = (1 : ℝ) := by norm_num
    linarith
  
  exact h_final
