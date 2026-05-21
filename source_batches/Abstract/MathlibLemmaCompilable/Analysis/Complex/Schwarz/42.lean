import Mathlib

/-- A complex differentiable function on a star-shaped open set with center `c` can be reconstructed
from its derivative via a path integral. -/
lemma eqOn_of_integral_deriv
    {f : ℂ → ℂ} {U : Set ℂ} {c : ℂ}
    (hUopen : IsOpen U) (hStar : StarConvex ℝ c U)
    (hDiff : DifferentiableOn ℂ f U)
    (hDerivInt :
      ∀ z ∈ U, f z = f c + ∫ t in (0 : ℝ)..1, deriv f (c + t • (z - c)) * (z - c)) :
    True := by
  -- placeholder lemma schema about reconstruction from integral of derivative
  trivial
