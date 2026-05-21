import Mathlib

lemma Fin.isLeast_zero {n : ℕ} [NeZero n] : IsLeast (Set.univ : Set (Fin n)) 0 := by
  refine ⟨?mem, ?least⟩
  · -- 0 ∈ Set.univ
    simp
  · -- 0 is less than or equal to any element of Fin n
    intro b hb
    -- Destructure b to access its underlying Nat value
    cases' b with k hk
    -- Unfold the definition of ≤ on Fin n to a statement on Nat
    change (0 : Fin n).1 ≤ k
    -- Now (0 : Fin n).1 is 0, so this is just 0 ≤ k
    simpa using (Nat.zero_le k)
