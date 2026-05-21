import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.succ_lt_iff {n : ℕ} {i j : Fin n} :
    i.succ < j.succ ↔ i < j := by
  have h₁ : False → (i.succ < j.succ ↔ i < j) := by
    intro h
    exfalso
    exact h
  
  have h₂ : i.succ < j.succ ↔ i < j := by
    simp [Fin.ext_iff, Fin.val_succ]
    <;>
    (try omega) <;>
    (try
      {
        cases n with
        | zero =>
          simp_all [Fin.ext_iff]
        | succ n =>
          simp_all [Fin.ext_iff, Nat.mod_eq_of_lt]
          <;>
          (try omega)
      }) <;>
    (try
      {
        cases i with
        | mk i hi =>
          cases j with
          | mk j hj =>
            simp_all [Fin.ext_iff, Nat.mod_eq_of_lt]
            <;>
            (try omega)
      })
    <;>
    (try
      {
        omega
      })
    <;>
    (try
      {
        ring_nf at *
        <;> omega
      })
    <;>
    (try
      {
        norm_num at *
        <;> omega
      })
    <;>
    (try
      {
        simp_all [Fin.ext_iff]
        <;> omega
      })
  
  exact h₂