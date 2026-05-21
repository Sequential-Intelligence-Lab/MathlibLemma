import Mathlib

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

lemma real_inner_self_ne_zero (x : E) :
    inner ℝ x x ≠ 0 ↔ x ≠ 0 := by
  -- Start from the standard characterization `inner x x = 0 ↔ x = 0`
  have h : inner ℝ x x = 0 ↔ x = 0 :=
    (inner_self_eq_zero : inner ℝ x x = 0 ↔ x = 0)
  -- Negate both sides and simplify `¬(a = b)` to `a ≠ b`
  simpa using (not_congr h)

lemma real_inner_self_ne_zero' (x : E) :
    inner ℝ x x ≠ 0 ↔ x ≠ 0 := by
  simpa using real_inner_self_ne_zero (x := x)
