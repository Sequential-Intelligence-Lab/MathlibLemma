import Mathlib

lemma Real.rpow_add_eq_one_iff {x y : ℝ} (hx : 0 < x) (hx1 : x ≠ 1) :
    x ^ y + x ^ (-y) = 2 ↔ y = 0 := by
  constructor
  · intro h
    have hx0 : 0 ≤ x := le_of_lt hx
    have hxyp : 0 < x ^ y := Real.rpow_pos_of_pos hx y
    have h' : x ^ y + (x ^ y)⁻¹ = 2 := by
      simpa [Real.rpow_neg hx0 y] using h
    set a : ℝ := x ^ y
    have ha : 0 < a := by simpa [a] using hxyp
    have h'' : a + a⁻¹ = 2 := by simpa [a] using h'
    have hmul : a * a + 1 = a * 2 := by
      have := congrArg (fun t : ℝ => a * t) h''
      -- `a * (a + a⁻¹) = a * 2` and `a ≠ 0`.
      simpa [mul_add, mul_assoc, ha.ne'] using this
    have ha1 : a = 1 := by
      nlinarith [hmul]
    have hxy1 : x ^ y = 1 := by simpa [a] using ha1
    have hxy0 : x ^ y = x ^ (0 : ℝ) := by
      simpa [Real.rpow_zero] using hxy1
    exact (Real.rpow_right_inj (x := x) (y := y) (z := 0) hx hx1).1 hxy0
  · intro hy
    subst hy
    simp [Real.rpow_zero]
    norm_num
