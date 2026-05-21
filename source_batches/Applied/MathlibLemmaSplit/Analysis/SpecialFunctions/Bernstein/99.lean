import Mathlib

-- 100. A lemma giving an alternative characterization of `z : Fin (n+1) → I`
lemma bernstein_index_embedding
    (n : ℕ) :
    Function.Embedding fun k : Fin (n+1) => (z (n := n) k : I) := by
  sorry
