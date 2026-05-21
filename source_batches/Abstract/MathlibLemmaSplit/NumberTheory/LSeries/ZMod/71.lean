import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma mellin_eq_Laplace_log {f : ℝ → ℝ} {s : ℂ}
    (hpos : ∀ x > 0, 0 ≤ f x)
    (hcont : ContinuousOn f (Set.Ioi 0))
    (hdec : ∀ x ≥ 1, f (2 * x) ≤ f x)
    (hint : IntegrableOn (fun x ↦ (x : ℂ) ^ (s - 1) * f x) (Set.Ioi 0) volume) :
    ∫ x in (0 : ℝ)..∞, (x : ℂ) ^ (s - 1) * f x =
      ∫ x in (0 : ℝ)..∞, Complex.exp (-s * Complex.log x) * f x := by
  sorry
