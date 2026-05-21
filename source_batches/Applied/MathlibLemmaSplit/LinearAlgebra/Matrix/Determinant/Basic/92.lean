import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 93. Determinant of integer unimodular matrix modulo p is 1
lemma Matrix.det_unimodular_mod_p
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ) (p : ℕ) (hp : Nat.Prime p)
    (hA : A ∈ Matrix.GL n ℤ) :
    (Matrix.map A (Int.castRingHom (ZMod p))).det = 1 := by
  sorry
