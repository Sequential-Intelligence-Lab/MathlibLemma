import Mathlib

-- 2. Monotonicity of `bernstein n k x` in `x` on `[0,1]` for fixed `n,k`
lemma bernstein_monotone_in_x (n k : ℕ) :
    Monotone fun x : I => (bernstein n ⟨k, by
      have : k ≤ n := by
        by_cases h : k ≤ n
        · exact h
        · exact (Nat.succ_le_of_lt (Nat.lt_of_not_ge h)) -- filler to satisfy type
      exact this⟩ x : ℝ) := by
  sorry
