import Mathlib

lemma sqrt_eq_iff_sq_eq_abs {x y : ℝ} (hx : 0 ≤ x) :
    √x = |y| ↔ x = y ^ 2 := by
  constructor
  · -- Forward direction: √x = |y| → x = y^2
    intro h
    -- Square both sides
    have hsq : (√x) ^ 2 = (|y|) ^ 2 := by
      simpa [h]
    -- Relate (√x)^2 to x using the sqrt lemma
    have hx2 : (√x) ^ 2 = x := by
      simpa using (Real.sq_sqrt hx)
    -- Rewrite x in terms of (√x)^2 and combine with hsq
    have hx2' : x = (√x) ^ 2 := hx2.symm
    have hxy_abs_sq : x = (|y|) ^ 2 := hx2'.trans hsq
    -- Replace (|y|)^2 with y^2
    simpa [sq_abs] using hxy_abs_sq
  · -- Backward direction: x = y^2 → √x = |y|
    intro hxy
    -- Apply sqrt to both sides
    have h' : √x = Real.sqrt (y ^ 2) := by
      have := congrArg Real.sqrt hxy
      -- `this` has type `Real.sqrt x = Real.sqrt (y ^ 2)`
      simpa using this
    -- Simplify sqrt(y^2) to |y|
    simpa [Real.sqrt_sq_eq_abs] using h'