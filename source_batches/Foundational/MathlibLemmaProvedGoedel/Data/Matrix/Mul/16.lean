import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
  have h_sum : v ⬝ᵥ w = ∑ i : Fin 2, v i * w i := by
    rfl
  
  have h_expand_sum : ∑ i : Fin 2, v i * w i = v ⟨0, by decide⟩ * w ⟨0, by decide⟩ + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
    simp [Fin.sum_univ_succ]
    <;>
    simp_all [Fin.ext_iff, Fin.val_zero, Fin.val_succ]
    <;>
    ring
    <;>
    rfl
  
  have h_final : v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩ + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
    rw [h_sum]
    rw [h_expand_sum]
  
  apply h_final