import Mathlib

lemma Real.log_image_Ioi : Real.log '' Set.Ioi (0 : ℝ) = Set.univ := by
  -- Use the characterization of `= univ` via `forall`.
  apply Set.eq_univ_iff_forall.mpr
  intro y
  -- Show that any real `y` is in the image of `log` of `(0, ∞)` via `exp y`.
  refine ⟨Real.exp y, ?_, ?_⟩
  · -- Positivity of `exp` gives membership in `Set.Ioi (0 : ℝ)`.
    exact Real.exp_pos y
  · -- `log (exp y) = y`.
    simpa using Real.log_exp y