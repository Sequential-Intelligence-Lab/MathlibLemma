import Mathlib

-- 86. A lemma about the symmetry of Bernstein polynomials
lemma bernstein_symmetry
    (n k : ℕ) (x : I) :
    bernstein n k x = bernstein n (n - k) (⟨1 - x, by
      have hx := x.property
      exact ⟨by linarith, by linarith⟩⟩) := by
  sorry
