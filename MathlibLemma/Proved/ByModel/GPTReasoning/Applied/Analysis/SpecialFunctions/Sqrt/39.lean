import Mathlib

lemma sqrt_eq_iff_sq_eq_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt x = Real.sqrt y ↔ x = y := by
  constructor
  · intro h
    have hsq : Real.sqrt x * Real.sqrt x = Real.sqrt y * Real.sqrt y :=
      congrArg (fun t => t * t) h
    simpa [Real.mul_self_sqrt hx, Real.mul_self_sqrt hy] using hsq
  · intro h
    simpa [h]