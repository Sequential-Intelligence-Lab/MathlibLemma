import Mathlib

lemma sqrt_eq_iff_sq_eq {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x = √y ↔ x = y := by
  constructor
  · intro h
    -- Square both sides of the equality of square roots
    have hsq : (√x) ^ 2 = (√y) ^ 2 := congrArg (fun t => t ^ 2) h
    -- Use that (√x)^2 = x and (√y)^2 = y for nonnegative x, y
    simpa [pow_two, Real.mul_self_sqrt hx, Real.mul_self_sqrt hy] using hsq
  · intro h
    -- Equality of arguments implies equality of their square roots
    simpa [h]
