import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Seq.length_take_eq_min
    (s : List α) (n : ℕ) :
    (s.take n).length = min s.length n := by
  have h_main : ∀ (s : List α) (n : ℕ), (s.take n).length = min s.length n := by
    intro s
    induction' s with x xs ih
    · -- Base case: s = []
      intro n
      simp
    · -- Inductive step: s = x :: xs
      intro n
      induction' n with k
      · -- Case n = 0
        simp
      · -- Case n = k + 1
        simp_all [List.take, List.length, min_eq_left, min_eq_right, Nat.succ_le_succ_iff]
        <;>
        (try omega) <;>
        (try
          {
            cases' le_total xs.length k with h h <;>
              simp_all [Nat.succ_eq_add_one, min_eq_left, min_eq_right, add_assoc]
            <;>
              (try omega)
          })
        <;>
        (try
          {
            cases' le_total xs.length k with h h <;>
              simp_all [Nat.succ_eq_add_one, min_eq_left, min_eq_right, add_assoc]
            <;>
              (try omega)
          })
        <;>
        (try
          {
            omega
          })
  
  exact h_main s n