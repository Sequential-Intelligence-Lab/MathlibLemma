import Mathlib

/-- The nilpotent part obtained from Newton iteration for the characteristic polynomial of a matrix
is similar to the classical nilpotent part in Jordan decomposition. -/
lemma Matrix.newton_nilpotent_part_similar
    {K : Type*} [Field K] {n : Type*} [Fintype n]
    (A : Matrix n n K) :
    ∃ N : Matrix n n K,
      IsNilpotent N ∧
      ∃ S : Matrix n n K, IsUnit S.det ∧
        S ⬝ N ⬝ S⁻¹ =
          (Polynomial.charpoly A).newtonMap^[100] A - A := by
  sorry
