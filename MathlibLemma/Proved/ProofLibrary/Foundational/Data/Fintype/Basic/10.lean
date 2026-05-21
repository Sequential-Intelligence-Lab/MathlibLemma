import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat
open Finset

theorem Finset.univ_fin_eq_biUnion_singleton (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).biUnion
        (fun k => if h : k < n then ({⟨k, h⟩} : Finset (Fin n)) else ∅) := by
  ext x
  have h1 : x.val < n := x.isLt
  have h2 : x.val ∈ Finset.range n := by
    simp at *
    all_goals omega
  constructor
  · -- Assume x ∈ univ, show x ∈ biUnion
    intro h
    have h5 : x ∈ (Finset.range n).biUnion (fun k => if h : k < n then ({⟨k, h⟩} : Finset (Fin n)) else ∅) := by
      apply Finset.mem_biUnion.mpr
      use x.val
      have hx1 : x.val ∈ Finset.range n := h2
      have hx2 : x.val < n := h1
      have h6 : (if h : x.val < n then ({⟨x.val, h⟩} : Finset (Fin n)) else ∅) = ({⟨x.val, by omega⟩} : Finset (Fin n)) := by
        have hx2 : x.val < n := h1
        simp [hx2]
      rw [h6]
      have h_eq : (⟨x.val, by omega⟩ : Fin n) = x := by
        simp [Subtype.ext_iff]
      simp [h_eq]
    exact h5
  · -- Assume x ∈ biUnion, show x ∈ univ
    intro h
    simp
