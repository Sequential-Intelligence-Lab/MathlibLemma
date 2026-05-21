import Mathlib

lemma sqrt_mem_closure_image_Ici (x : ℝ) :
    √x ∈ closure (Real.sqrt '' Set.Ici 0) := by
  -- Step 1: Identify the image of [0, ∞) under sqrt as [0, ∞).
  have image_eq_Ici : Real.sqrt '' Set.Ici (0 : ℝ) = Set.Ici (0 : ℝ) := by
    apply Set.Subset.antisymm
    · -- `Real.sqrt '' Set.Ici 0 ⊆ Set.Ici 0`
      intro y hy
      rcases hy with ⟨z, hz, rfl⟩
      exact Real.sqrt_nonneg z
    · -- `Set.Ici 0 ⊆ Real.sqrt '' Set.Ici 0`
      intro y hy
      -- take z = y^2
      refine ⟨y ^ 2, ?_, ?_⟩
      · -- z ≥ 0
        exact sq_nonneg y
      · -- sqrt (y^2) = y, since y ≥ 0
        have h1 : Real.sqrt (y ^ 2) = |y| := by
          simpa [pow_two] using Real.sqrt_sq_eq_abs y
        have h2 : |y| = y := abs_of_nonneg hy
        simpa [pow_two, h2] using h1

  -- Step 2: The image is closed, so its closure is itself.
  have hclosure :
      closure (Real.sqrt '' Set.Ici (0 : ℝ)) = Real.sqrt '' Set.Ici (0 : ℝ) := by
    have hclosureIci :
        closure (Set.Ici (0 : ℝ)) = Set.Ici (0 : ℝ) :=
      (isClosed_Ici : IsClosed (Set.Ici (0 : ℝ))).closure_eq
    simpa [image_eq_Ici] using hclosureIci

  -- Step 3: Show `√x` lies in the image (hence in the closed set).
  have hxImage : √x ∈ Real.sqrt '' Set.Ici (0 : ℝ) := by
    -- `sqrt_nonneg x` says `0 ≤ √x`, i.e. `√x ∈ Ici 0`
    have hxIci : √x ∈ Set.Ici (0 : ℝ) := by
      show 0 ≤ √x
      exact Real.sqrt_nonneg x
    simpa [image_eq_Ici] using hxIci

  -- Step 4: Conclude membership in the closure (which equals the set).
  simpa [hclosure] using hxImage