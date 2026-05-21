import Mathlib

lemma integral_cos_sq_add_sin_sq (a b : ℝ) :
    ∫ x in a..b, (Real.cos x ^ 2 + Real.sin x ^ 2) = b - a := by
  -- First, identify the integrand with the constant function 1
  have h :
      (fun x => Real.cos x ^ 2 + Real.sin x ^ 2) =
      (fun _ : ℝ => (1 : ℝ)) := by
    funext x
    -- Use the Pythagorean identity cos^2 x + sin^2 x = 1
    simpa using Real.cos_sq_add_sin_sq x
  -- Rewrite the integral with the constant integrand
  calc
    ∫ x in a..b, (Real.cos x ^ 2 + Real.sin x ^ 2)
        = ∫ x in a..b, (1 : ℝ) := by simp [h]
    _ = (1 : ℝ) * (b - a) := by
      -- standard formula for the integral of a constant over [a, b]
      simpa using (intervalIntegral.integral_const (a := a) (b := b) (c := (1 : ℝ)))
    _ = b - a := by
      ring