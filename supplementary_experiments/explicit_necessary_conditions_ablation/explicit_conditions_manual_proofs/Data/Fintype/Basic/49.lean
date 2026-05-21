import Mathlib

lemma Finset_univ_filter_subtype_fixed_2 {α : Type*} [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    (Finset.univ.filter (fun x : α => p x)) =
      (Fintype.elems (α := {x // p x})).map
        ⟨Subtype.val, by
          intro x y h
          cases x
          cases y
          cases h
          rfl⟩ := by
  ext x
  constructor
  · intro hx
    let y : {x // p x} := ⟨x, (Finset.mem_filter.mp hx).2⟩
    refine Finset.mem_map.2 ?_
    refine ⟨y, ?_, rfl⟩
    simpa [y] using (Fintype.complete y)
  · intro hx
    rcases Finset.mem_map.1 hx with ⟨y, _, rfl⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, y.2⟩
