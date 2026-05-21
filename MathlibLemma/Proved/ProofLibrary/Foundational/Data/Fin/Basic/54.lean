import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.sup_univ_eq_last {n : ℕ} :
    sSup (Set.univ : Set (Fin (n + 1))) = Fin.last n := by
  have h₁ : ∀ (x : Fin (n + 1)), x ≤ Fin.last n := by
    intro x
    have h : x.val ≤ n := by
      have h₂ : x.val < n + 1 := x.is_lt
      omega
    -- Since x.val ≤ n and Fin.last n has value n, we have x ≤ Fin.last n
    exact Fin.le_iff_val_le_val.mpr h
  
  have h₂ : sSup (Set.univ : Set (Fin (n + 1))) = Fin.last n := by
    -- Show that Fin.last n is the maximum element in the set
    have h₃ : IsGreatest (Set.univ : Set (Fin (n + 1))) (Fin.last n) := by
      refine' ⟨by trivial, _⟩
      -- Every element in the set is less than or equal to Fin.last n
      intro x _
      exact h₁ x
    -- The supremum of the set is the greatest element
    have h₄ : sSup (Set.univ : Set (Fin (n + 1))) = Fin.last n := by
      rw [h₃.csSup_eq]
      <;> simp
    exact h₄
  
  apply h₂
