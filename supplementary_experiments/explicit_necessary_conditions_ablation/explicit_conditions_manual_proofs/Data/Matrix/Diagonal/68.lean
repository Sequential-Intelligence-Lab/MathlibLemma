import Mathlib

lemma diag_ofNat_fixed_2_new
    {n : Type _} [DecidableEq n] [Fintype n]
    {α : Type _} [Semiring α]
    (k : ℕ) :
    Matrix.diag (Matrix.scalar n (OfNat.ofNat k : α)) =
      fun _ : n => (OfNat.ofNat k : α) := by
  funext i
  simp [Matrix.scalar, Matrix.diag]
