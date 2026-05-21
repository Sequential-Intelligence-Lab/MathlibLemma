import Mathlib

lemma domain_mvt_monovariate {f : ℝ → ℝ} {s : Set ℝ} {a b : ℝ}
    (hf : ∀ x ∈ s, HasDerivWithinAt f (derivWithin f s x) s x)
    (hs : Convex ℝ s) (ha : a ∈ s) (hb : b ∈ s) (hab : a < b) :
    ∃ c ∈ Set.Ioo a b, f b - f a = derivWithin f s c * (b - a) := by
  sorry
