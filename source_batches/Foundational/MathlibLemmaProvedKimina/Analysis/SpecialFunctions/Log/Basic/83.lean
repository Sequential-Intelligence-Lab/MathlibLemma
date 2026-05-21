import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_npow (x : ℝ) (n : ℕ) :
    Real.log (Nat.iterate (fun y => y * x) n 1) =
      Real.log (x ^ n) := by
  have h1 : Nat.iterate (fun y : ℝ => y * x) n 1 = x ^ n := by
    have h2 : ∀ (m : ℕ), Nat.iterate (fun y : ℝ => y * x) m 1 = x ^ m := by
      intro m
      induction m with
      | zero =>
        simp
      | succ k ih =>
        have eq1 : Nat.iterate (fun y : ℝ => y * x) (k + 1) 1 = (Nat.iterate (fun y : ℝ => y * x) k 1) * x := by
          simp [Function.iterate_succ_apply']
          all_goals ring_nf
        rw [eq1]
        rw [ih]
        ring_nf
    exact h2 n
  rw [h1]