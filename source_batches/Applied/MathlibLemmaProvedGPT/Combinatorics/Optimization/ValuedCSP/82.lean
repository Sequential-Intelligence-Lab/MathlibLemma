import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Equiv.perm_sum_univ
    [AddCommMonoid β] [Fintype α] (e : α ≃ α) (f : α → β) :
    (Finset.univ : Finset α).sum (fun x => f (e x)) =
    (Finset.univ : Finset α).sum f := by
  -- `univ` mapped along an equivalence is still `univ`
  have hmap : (Finset.univ.map e.toEmbedding : Finset α) = Finset.univ := by
    simpa using (Finset.univ_map_equiv_toEmbedding e)
  -- Relate the sum over `f ∘ e` on `univ` to the sum of `f` on the mapped finset
  have hsum :
      (Finset.univ : Finset α).sum (fun x => f (e x)) =
        (Finset.univ.map e.toEmbedding).sum f := by
    -- `Finset.sum_map`:
    -- (s.map e).sum f = s.sum (fun x => f (e x))
    -- we use it with `s = univ`, `e = e.toEmbedding`, `f = f`, then flip the equality.
    simpa using
      (Finset.sum_map (s := (Finset.univ : Finset α))
        (e := e.toEmbedding) (f := f)).symm
  calc
    (Finset.univ : Finset α).sum (fun x => f (e x))
        = (Finset.univ.map e.toEmbedding).sum f := hsum
    _   = (Finset.univ : Finset α).sum f := by
          simpa [hmap]

/-! ### Matrix-like lemmas (on `Fin` indexed functions) -/