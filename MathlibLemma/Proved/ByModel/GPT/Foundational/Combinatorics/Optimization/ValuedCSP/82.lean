import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Equiv.perm_sum_univ
    [AddCommMonoid β] [Fintype α] (e : α ≃ α) (f : α → β) :
    (Finset.univ : Finset α).sum (fun x => f (e x)) =
    (Finset.univ : Finset α).sum f := by
  classical
  -- `sum_map` with the embedding coming from `e`
  -- gives: (univ.map e.toEmbedding).sum f =
  --        univ.sum (fun x => f (e x))
  -- Taking symmetry and simplifying `univ.map e.toEmbedding` to `univ`
  -- yields the desired statement.
  have h := Finset.sum_map (Finset.univ : Finset α) e.toEmbedding f
  simpa using h.symm

/-! ### Matrix-like lemmas (on `Fin` indexed functions) -/