import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_series_limit
    {f g : ℕ → ℝ} {f' g' : ℕ → ℝ} {l : Filter ℝ}
    (hf : ∀ n, f n = f' n)
    (hg : ∀ n, g n = g' n)
    (hgz : ∀ n, g' n ≠ 0)
    (hfsum : Summable f)
    (hgsum : Summable g)
    (hdiv : Tendsto (fun n => f' n / g' n) atTop l) :
    Tendsto (fun n => (∑ k in Finset.range n, f k) / (∑ k in Finset.range n, g k)) atTop l := by
  sorry
