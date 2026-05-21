import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.ext_val_iff {n : ℕ} {i j : Fin n} : i.val = j.val ↔ i = j := by
  have h_forward : i.val = j.val → i = j := by
    intro h
    have h₁ : i.val = j.val := h
    -- Use the fact that if the values are equal, then the elements are equal
    -- because the isLt fields are proofs of the same statement
    cases i
    cases j
    simp_all (config := {decide := true})
    <;>
    (try contradiction) <;>
    (try decide) <;>
    (try simp_all (config := {decide := true})) <;>
    (try omega) <;>
    (try
      {
        -- Use the fact that if the values are equal, then the proofs are the same
        -- because the statement is the same
        trivial
      })
    <;>
    (try
      {
        -- Use the fact that if the values are equal, then the proofs are the same
        -- because the statement is the same
        simp_all (config := {decide := true})
        <;>
        (try contradiction) <;>
        (try decide) <;>
        (try omega) <;>
        (try trivial)
      })
  
  have h_backward : i = j → i.val = j.val := by
    intro h
    rw [h]
    <;> simp_all
  
  constructor
  · -- Prove the forward direction: if i.val = j.val, then i = j
    exact h_forward
  · -- Prove the backward direction: if i = j, then i.val = j.val
    exact h_backward