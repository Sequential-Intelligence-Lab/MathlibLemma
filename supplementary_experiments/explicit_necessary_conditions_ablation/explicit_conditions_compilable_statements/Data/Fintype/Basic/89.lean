import Mathlib

lemma Finset_univ_subtype_fixed_2
    (α : Type _) (s : Set α) [Fintype α]
    [DecidableEq α] [DecidablePred fun x : α => s x] [Fintype {x // s x}] :
    (Finset.univ : Finset {x // s x}) =
      (Finset.univ.filter fun x : α => s x).attach.map
        { toFun := fun x => ⟨x.1, by
            -- x : {x // x ∈ (Finset.univ.filter fun x : α => s x)}
            -- just leave the proof as sorry
            sorry⟩,
          inj' := by
            -- leave injectivity proof as sorry
            intro x y h
            sorry } := by
  sorry