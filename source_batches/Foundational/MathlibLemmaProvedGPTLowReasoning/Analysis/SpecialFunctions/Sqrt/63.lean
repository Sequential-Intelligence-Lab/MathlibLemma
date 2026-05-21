import Mathlib

lemma sqrt_image_Ioi :
    Real.sqrt '' Set.Ioi (0 : ℝ) = Set.Ioi 0 := by
  ext y
  constructor
  · -- `⊆` direction: if y is sqrt of a positive x, then y > 0
    rintro ⟨x, hx_pos, rfl⟩
    -- hx_pos : 0 < x
    exact Real.sqrt_pos.mpr hx_pos
  · -- `⊇` direction: given y > 0, show y is sqrt of a positive number
    intro hy_pos
    -- hy_pos : 0 < y
    refine ⟨y^2, ?_, ?_⟩
    · -- show 0 < y^2
      have : 0 < y * y := mul_pos hy_pos hy_pos
      simpa [pow_two] using this
    · -- show sqrt (y^2) = y
      have hy_nonneg : 0 ≤ y := le_of_lt hy_pos
      -- sqrt (y^2) = |y|, and |y| = y since y ≥ 0
      simpa [Real.sqrt_sq_eq_abs, hy_nonneg, pow_two]