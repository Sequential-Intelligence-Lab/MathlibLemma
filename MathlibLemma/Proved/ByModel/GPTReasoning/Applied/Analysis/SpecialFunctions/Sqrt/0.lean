import Mathlib

lemma sqrt_eq_iff_sq_eq {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x = √y ↔ x = y := by
  constructor
  · intro h
    -- Square both sides
    have hs : (√x)^2 = (√y)^2 := congrArg (fun t => t ^ 2) h
    -- Use Real.sq_sqrt to rewrite the squares
    simpa [Real.sq_sqrt hx, Real.sq_sqrt hy] using hs
  · intro h
    -- Rewrite using x = y
    simpa [h]