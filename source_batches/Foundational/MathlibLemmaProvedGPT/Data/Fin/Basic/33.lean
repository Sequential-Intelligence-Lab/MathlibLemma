import Mathlib

lemma Fin.zero_lt_iff_ne_zero {n : ℕ} [NeZero n] (i : Fin n) : 0 < i ↔ i ≠ 0 := by
  -- Work with the underlying natural number of `i`
  cases' i with k hk
  -- Now goal becomes `0 < (Fin.mk k hk) ↔ Fin.mk k hk ≠ 0`
  -- Reduce `Fin` inequalities/equalities to `Nat` ones
  change 0 < k ↔ (⟨k, hk⟩ : Fin n) ≠ 0
  -- Express the RHS in terms of `k`
  have : (⟨k, hk⟩ : Fin n) ≠ 0 ↔ k ≠ 0 := by
    constructor
    · intro h h0
      apply h
      -- Turn `k = 0` into equality in `Fin`
      ext
      simpa [h0]
    · intro hk0 hFin
      have : (⟨k, hk⟩ : Fin n).1 = 0 := by
        -- from equality in `Fin`, get equality of `val`
        simpa using congrArg Fin.val hFin
      exact hk0 this
  -- Use `Nat.pos_iff_ne_zero` to finish
  simpa [this] using (Nat.pos_iff_ne_zero (n := k))