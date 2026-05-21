import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.geom_mean_eq_exp_log_mean
    {ι : Type _} (s : Finset ι)
    (w z : ι → ℝ)
    (hw : ∀ ⦃i⦄, i ∈ s → 0 ≤ w i)
    (hw' : Finset.sum s (fun i => w i) = 1)
    (hz : ∀ ⦃i⦄, i ∈ s → 0 < z i) :
    Finset.prod s (fun i => z i ^ (w i)) =
      Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) := by
  have h1 : ∀ (i : ι), i ∈ s → z i ^ (w i) = Real.exp (w i * Real.log (z i)) := by
    intro i hi
    have hz_i : 0 < z i := hz hi
    have h : z i ^ (w i) = Real.exp (w i * Real.log (z i)) := by
      rw [Real.rpow_def_of_pos hz_i]
      <;> ring_nf
      <;> field_simp [Real.log_mul, Real.log_rpow, Real.log_exp]
      <;> ring_nf
    exact h
  
  have h2 : Finset.prod s (fun i => z i ^ (w i)) = Finset.prod s (fun i => Real.exp (w i * Real.log (z i))) := by
    apply Finset.prod_congr rfl
    intro i hi
    rw [h1 i hi]
  
  have h3 : Finset.prod s (fun i => Real.exp (w i * Real.log (z i))) = Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) := by
    have h3₁ : Finset.prod s (fun i => Real.exp (w i * Real.log (z i))) = Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) := by
      rw [show (Finset.prod s (fun i => Real.exp (w i * Real.log (z i)))) = Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) by
        rw [Real.exp_sum]
        <;>
        simp [Finset.prod_const, Finset.card_univ]
        <;>
        ring_nf
        ]
    rw [h3₁]
  
  have h4 : Finset.prod s (fun i => z i ^ (w i)) = Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) := by
    calc
      Finset.prod s (fun i => z i ^ (w i)) = Finset.prod s (fun i => Real.exp (w i * Real.log (z i))) := by rw [h2]
      _ = Real.exp (Finset.sum s (fun i => w i * Real.log (z i))) := by rw [h3]
  
  apply h4