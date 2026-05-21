import Mathlib

lemma Fin.isLeast_zero {n : ℕ} [NeZero n] : IsLeast (Set.univ : Set (Fin n)) 0 := by
  refine ⟨?_, ?_⟩
  · -- 0 ∈ Set.univ
    simp
  · -- 0 is less than or equal to any element of Fin n
    intro b _
    simpa using (Fin.zero_le b)