import Mathlib

theorem Real.deriv_exp_add (a : ℝ) :
    deriv (fun t => Real.exp (t + a)) = fun t => Real.exp (t + a) := by
  funext t
  -- Derivative of the inner function g(t) = t + a is 1
  have h₁ : HasDerivAt (fun s : ℝ => s + a) 1 t := by
    simpa using (hasDerivAt_id (x := t)).add_const a
  -- Apply chain rule to exp ∘ (· + a)
  have h₂ := (Real.hasDerivAt_exp (t + a)).comp t h₁
  -- Extract the derivative at point t
  have hderiv := h₂.deriv
  -- Simplify the resulting expression
  simpa [mul_one] using hderiv
