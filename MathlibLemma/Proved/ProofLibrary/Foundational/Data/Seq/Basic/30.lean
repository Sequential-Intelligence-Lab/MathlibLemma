import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

theorem drop_add
    (s : Seq α) (m n : ℕ) :
    s.drop (m + n) = (s.drop m).drop n := by
  induction n with
  | zero =>
    simp
  | succ k ih =>
    have h1 : s.drop (m + (k + 1 : ℕ)) = (s.drop (m + k)).drop 1 := by
      simp [Nat.add_succ, Stream'.Seq.drop]
    have h2 : (s.drop m).drop (k + 1 : ℕ) = ((s.drop m).drop k).drop 1 := by
      simp [Nat.add_succ, Stream'.Seq.drop]
    rw [h1, h2]
    rw [ih]
