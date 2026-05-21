import Mathlib

lemma sqrt_eq_iff_sq_eq_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt x = Real.sqrt y ↔ x = y := by
  constructor
  · intro h
    -- Square both sides of the equality of square roots
    have h' := congrArg (fun t => t * t) h
    -- Simplify using sqrt_mul_self, valid under nonnegativity assumptions
    simpa [Real.sqrt_mul_self, hx, hy] using h'
  · intro h
    -- If x = y, then sqrt x = sqrt y by rewriting
    simpa [h]
