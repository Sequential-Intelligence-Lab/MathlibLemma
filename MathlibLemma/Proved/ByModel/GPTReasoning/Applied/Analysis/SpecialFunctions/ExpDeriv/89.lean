import Mathlib

theorem Real.deriv_exp_add (a : ℝ) :
    deriv (fun t => Real.exp (t + a)) = fun t => Real.exp (t + a) := by
  funext t
  -- Build the derivative via HasDerivAt and then extract `deriv`
  have h :
      HasDerivAt (fun t => Real.exp (t + a))
        (Real.exp (t + a)) t := by
    -- Chain rule: exp ∘ (t ↦ t + a)
    -- Start from `Real.hasDerivAt_exp` and compose with `t ↦ t + a`
    simpa using
      (Real.hasDerivAt_exp (t + a)).comp t
        ((hasDerivAt_id t).add_const a)
  -- Turn the HasDerivAt statement into a `deriv` equality
  simpa using h.deriv