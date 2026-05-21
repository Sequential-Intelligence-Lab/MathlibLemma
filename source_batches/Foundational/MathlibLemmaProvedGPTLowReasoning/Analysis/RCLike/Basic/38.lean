import Mathlib

lemma RCLike.im_conj_mul (K : Type*) [RCLike K] (z : K) :
    RCLike.im (star z * z) = 0 := by
  -- Use the formula for the imaginary part of a product
  have h₀ :
      RCLike.im (star z * z)
        = RCLike.re (star z) * RCLike.im z
          + RCLike.im (star z) * RCLike.re z := by
    simpa using (RCLike.im_mul (star z) z)

  -- Rewrite re/im of `star z` via the definition of `star` as conjugation
  have h₁ :
      RCLike.im (star z * z)
        = RCLike.re z * RCLike.im z
          + (- RCLike.im z) * RCLike.re z := by
    simpa [RCLike.star_def] using h₀

  -- Express this as a subtraction
  have h₂ :
      RCLike.im (star z * z)
        = RCLike.re z * RCLike.im z
          - RCLike.im z * RCLike.re z := by
    simpa [sub_eq_add_neg] using h₁

  -- Use commutativity in ℝ to show the RHS is zero
  calc
    RCLike.im (star z * z)
        = RCLike.re z * RCLike.im z
          - RCLike.im z * RCLike.re z := h₂
    _ = RCLike.re z * RCLike.im z
          - RCLike.re z * RCLike.im z := by
            simp [mul_comm]
    _ = 0 := sub_self _