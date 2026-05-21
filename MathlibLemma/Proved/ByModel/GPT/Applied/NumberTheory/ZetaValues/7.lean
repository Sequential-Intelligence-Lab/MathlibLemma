import Mathlib

lemma bernoulliFun_comp_linear (k : ℕ) (a b : ℝ) :
    bernoulliFun k (a * b) =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval (a * b) := by
  -- unfold the definition of bernoulliFun
  unfold bernoulliFun
  -- change aeval to eval₂, then eval₂ to eval of map
  simpa [Polynomial.aeval_def] using
    (Polynomial.eval₂_at (algebraMap ℚ ℝ) (a * b) (Polynomial.bernoulli k))