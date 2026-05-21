import Mathlib

-- 38. Bernstein polynomials form a partition of unity on `[0,1]`
lemma bernstein_partition_of_unity (n : ℕ) :
    ∀ x : unitInterval, (∑ k : Fin (n + 1), bernstein n k x) = 1 := by
  intro x
  classical
  -- Use the standard Bernstein sum identity on ℝ and convert the index type
  simpa [Fin.sum_univ_eq_sum_range] using
    (sum_bernstein (n := n) (x := (x : ℝ)))
