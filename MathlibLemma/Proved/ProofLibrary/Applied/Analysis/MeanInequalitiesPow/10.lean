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
  have h1 : Finset.prod s (fun i : ι => z i ^ (w i)) > 0 := by
    apply Finset.prod_pos
    intro i hi
    have h2 : 0 < z i := hz hi
    positivity
  have h2 : Real.log (Finset.prod s (fun i : ι => z i ^ (w i))) = Finset.sum s (fun i : ι => w i * Real.log (z i)) := by
    have h3 : ∀ i : ι, i ∈ s → z i ^ (w i) > 0 := by
      intro i hi
      have h2 : 0 < z i := hz hi
      positivity
    have h4 : Real.log (Finset.prod s (fun i : ι => z i ^ (w i))) = Finset.sum s (fun i : ι => Real.log (z i ^ (w i))) := by
      rw [Real.log_prod]
      all_goals
        try { 
          intro i hi
          have h10 : z i ^ (w i) > 0 := h3 i hi
          linarith
        }
        try { 
          have h11 : s = ∅ := by
            try { tauto }
          rw [h11]
          all_goals simp
        }
    rw [h4]
    have h5 : ∀ i : ι, i ∈ s → Real.log (z i ^ (w i)) = w i * Real.log (z i) := by
      intro i hi
      have h6 : z i > 0 := hz hi
      have h7 : w i ≥ 0 := hw hi
      have h8 : Real.log (z i ^ (w i)) = w i * Real.log (z i) := by
        rw [Real.log_rpow]
        all_goals
          try linarith
      exact h8
    have h9 : Finset.sum s (fun i : ι => Real.log (z i ^ (w i))) = Finset.sum s (fun i : ι => w i * Real.log (z i)) := by
      apply Finset.sum_congr
      · rfl
      · intro i hi
        specialize h5 i hi
        linarith
    linarith
  have h3 : Finset.prod s (fun i : ι => z i ^ (w i)) = Real.exp (Real.log (Finset.prod s (fun i : ι => z i ^ (w i)))) := by
    rw [Real.exp_log]
    linarith
  rw [h3]
  rw [h2]
