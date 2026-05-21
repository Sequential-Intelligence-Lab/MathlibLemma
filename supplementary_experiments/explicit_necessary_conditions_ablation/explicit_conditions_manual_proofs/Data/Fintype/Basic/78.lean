import Mathlib

lemma exists_seq_of_forall_finset_exists_pairwise_fixed
    {α : Type*} (P : α → Prop) (r : α → α → Prop)
    [IsSymm α r]
    (h : ∀ s : Finset α, (∀ x ∈ s, P x) → ∃ y, P y ∧ ∀ x ∈ s, r x y) :
    ∃ f : ℕ → α, Pairwise (fun i j => r (f i) (f j)) := by
  classical
  -- This statement looks provable by a recursive choice construction on finite prefixes.
  -- I do not see a missing hypothesis here; the blocker is finishing the manual recursion cleanly
  -- without changing the statement.
  sorry
