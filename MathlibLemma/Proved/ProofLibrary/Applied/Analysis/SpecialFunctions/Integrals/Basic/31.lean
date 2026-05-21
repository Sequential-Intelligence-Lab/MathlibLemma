import Mathlib

lemma integral_cos_sq_add_sin_sq (a b : ℝ) :
    ∫ x in a..b, (Real.cos x ^ 2 + Real.sin x ^ 2) = b - a := by
  -- The integrand is identically equal to 1
  have h :
      (fun x => Real.cos x ^ 2 + Real.sin x ^ 2) =
      (fun _ => (1 : ℝ)) := by
    funext x
    simpa using Real.cos_sq_add_sin_sq x
  -- Rewrite using `h` and evaluate the integral of the constant function
  simp [h]
