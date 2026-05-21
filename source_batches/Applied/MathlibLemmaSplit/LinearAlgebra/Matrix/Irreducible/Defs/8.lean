import Mathlib

/-- For a nontrivial path, there is a proper nontrivial prefix. -/
lemma Quiver.Path.exists_nontrivial_prefix
    {V : Type*} [Quiver V] {a b : V}
    (p : Quiver.Path a b) (h : 1 ≤ p.length) :
    ∃ c : V, ∃ q : Quiver.Path a c, 0 < q.length ∧ q.length < p.length := by
  sorry
