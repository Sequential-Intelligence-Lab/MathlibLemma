import Mathlib

open Complex

/-- A holomorphic map on the unit disk that preserves the pseudohyperbolic distance
    is (morally) a Möbius automorphism. Placeholder statement. -/
lemma moebius_of_preserves_pseudohyperbolic
    {f : ℂ → ℂ}
    (hDiff :
      DifferentiableOn ℂ f (Metric.ball (0 : ℂ) (1 : ℝ)))
    (h_maps :
      Set.MapsTo f (Metric.ball (0 : ℂ) (1 : ℝ))
                    (Metric.ball (0 : ℂ) (1 : ℝ)))
    (hps : ∀ {z} {w},
      z ∈ Metric.ball (0 : ℂ) (1 : ℝ) →
      w ∈ Metric.ball (0 : ℂ) (1 : ℝ) →
      ‖(f z - f w) / (1 - star (f w) * f z)‖ =
        ‖(z - w) / (1 - star w * z)‖) :
    ∃ φ : ℂ → ℂ, True := by
  sorry