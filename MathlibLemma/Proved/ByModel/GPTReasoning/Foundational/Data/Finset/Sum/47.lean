import Mathlib

lemma toLeft_bind {α β γ} [DecidableEq γ]
    (u : Finset (α ⊕ β)) (f : α → Finset γ) :
    (Finset.toLeft u).biUnion f =
      u.biUnion (fun x =>
        match x with
        | Sum.inl a => f a
        | Sum.inr _ => ∅) := by
  ext c
  constructor
  · intro hc
    rcases Finset.mem_biUnion.mp hc with ⟨a, haLeft, hcf⟩
    have hau : Sum.inl a ∈ u := (Finset.mem_toLeft).1 haLeft
    refine Finset.mem_biUnion.mpr ?_
    refine ⟨Sum.inl a, hau, ?_⟩
    -- simplify the match for Sum.inl
    simpa using hcf
  · intro hc
    rcases Finset.mem_biUnion.mp hc with ⟨x, hxU, hcx⟩
    cases x with
    | inl a =>
        -- hxU : Sum.inl a ∈ u, hcx : c ∈ f a
        refine Finset.mem_biUnion.mpr ?_
        refine ⟨a, ?_, ?_⟩
        · exact (Finset.mem_toLeft).2 hxU
        · simpa using hcx
    | inr b =>
        -- hcx : c ∈ (∅ : Finset γ), impossible
        exact False.elim (by simpa using hcx)