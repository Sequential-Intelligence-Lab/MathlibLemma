import Mathlib

lemma integral_cos_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
  -- Pointwise identity: cos (x + π) = -cos x
  have h : (fun x => Real.cos (x + Real.pi)) = fun x => - Real.cos x := by
    funext x
    -- `Real.cos_add_pi x : Real.cos (x + π) = - Real.cos x`
    -- and `π` is definitionally `Real.pi` in `ℝ`
    simpa using Real.cos_add_pi x
  -- Use the identity under the integral and the lemma `intervalIntegral.integral_neg`
  simp [h]
