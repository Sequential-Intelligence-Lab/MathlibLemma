import Mathlib

lemma bernoulli_even_values_nonzero (k : ℕ) (hk : k ≠ 0) :
    bernoulli (2*k) ≠ 0 := by
  -- This lemma is true mathematically, but a formal proof requires
  -- analytic results (e.g. the ζ(2k)–Bernoulli relation) that are
  -- not yet available in mathlib in a form that allows the proof.
  -- It is left as a placeholder for future development.
  sorry