import Mathlib

theorem Real.deriv_exp_sub (a : ℝ) :
    deriv (fun t => Real.exp (t - a)) = fun t => Real.exp (t - a) := by
  -- Prove equality of functions pointwise
  funext t
  -- Derivative of the inner map t ↦ t - a
  have h_inner : HasDerivAt (fun t : ℝ => t - a) 1 t := by
    -- Start from derivative of id and add constant -a
    have h_id : HasDerivAt (fun t : ℝ => t) 1 t := hasDerivAt_id t
    have h_add : HasDerivAt (fun t : ℝ => t + (-a)) 1 t :=
      h_id.add_const (-a)
    simpa [sub_eq_add_neg] using h_add
  -- Apply chain rule with outer function exp
  have h := (Real.hasDerivAt_exp (t - a)).comp t h_inner
  -- Convert HasDerivAt to statement about deriv and simplify
  have h' := h.deriv
  simpa using h'
