import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_eq_zero_of_disjoint_support
    [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α] [DecidableEq α]
    (v w : m → α)
    (hdisj :
      (Finset.univ.filter (fun j => v j ≠ 0)) ∩
      (Finset.univ.filter (fun j => w j ≠ 0)) = ∅) :
    v ⬝ᵥ w = 0 := by
  have h_main : ∀ (j : m), v j * w j = 0 := by
    intro j
    by_cases hjv : v j = 0
    · -- Case: v j = 0
      rw [hjv]
      simp
    · -- Case: v j ≠ 0
      have h1 : j ∈ Finset.univ.filter (fun j => v j ≠ 0) := by
        simp_all [Finset.mem_filter]
        <;> aesop
      have h2 : j ∉ Finset.univ.filter (fun j => w j ≠ 0) := by
        intro h
        have h3 : j ∈ (Finset.univ.filter (fun j => v j ≠ 0)) ∩ (Finset.univ.filter (fun j => w j ≠ 0)) := Finset.mem_inter.mpr ⟨h1, h⟩
        rw [hdisj] at h3
        simp at h3
      have h3 : w j = 0 := by
        by_contra hwj
        have h4 : j ∈ Finset.univ.filter (fun j => w j ≠ 0) := by
          simp_all [Finset.mem_filter]
          <;> aesop
        exact h2 h4
      rw [h3]
      simp
  
  have h_sum_zero : v ⬝ᵥ w = 0 := by
    calc
      v ⬝ᵥ w = ∑ j : m, v j * w j := rfl
      _ = ∑ j : m, 0 := by
        apply Finset.sum_congr rfl
        intro j _
        exact h_main j
      _ = 0 := by simp
  
  exact h_sum_zero