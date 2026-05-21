import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.castLT_val {n : ℕ} {i : Fin n} {h : i.val < n} :
    (Fin.castLT i h).val = i.val := by
  have h₁ : (Fin.castLT i h).val = i.val := by
    simp [Fin.castLT]
    <;>
    (try decide) <;>
    (try omega) <;>
    (try simp_all [Fin.ext_iff]) <;>
    (try aesop)
    <;>
    (try
      {
        cases i <;> simp_all [Fin.ext_iff]
        <;> omega
      })
  exact h₁