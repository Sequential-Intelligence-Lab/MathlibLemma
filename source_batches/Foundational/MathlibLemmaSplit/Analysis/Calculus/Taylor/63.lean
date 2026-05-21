import Mathlib

theorem taylor_isLittleO_polynomial
    (p : PolynomialModule ℝ E) (n : ℕ) (x₀ : ℝ)
    (hp : (PolynomialModule.degree p).get ≤ n) :
    (fun x => PolynomialModule.eval x p
              - taylorWithinEval (PolynomialModule.eval · p) n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry
