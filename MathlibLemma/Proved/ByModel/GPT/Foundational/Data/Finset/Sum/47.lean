import Mathlib

lemma toLeft_bind {α β γ} [DecidableEq γ]
    (u : Finset (α ⊕ β)) (f : α → Finset γ) :
    (Finset.toLeft u).biUnion f =
      u.biUnion (fun x =>
        match x with
        | Sum.inl a => f a
        | Sum.inr _ => ∅) := by
  classical
  ext g
  constructor
  · -- → direction
    intro hg
    rcases Finset.mem_biUnion.mp hg with ⟨a, ha_toLeft, hg_f⟩
    -- translate membership from toLeft u to u
    have ha_u : Sum.inl a ∈ u := by
      simpa [Finset.mem_toLeft] using ha_toLeft
    -- build membership in the right-hand biUnion
    apply Finset.mem_biUnion.mpr
    refine ⟨Sum.inl a, ha_u, ?_⟩
    -- the fiber at Sum.inl a is just f a
    simpa using hg_f
  · -- ← direction
    intro hg
    rcases Finset.mem_biUnion.mp hg with ⟨x, hx_u, hg_match⟩
    cases x with
    | inl a =>
        -- from Sum.inl a ∈ u get a ∈ toLeft u
        have ha_toLeft : a ∈ Finset.toLeft u := by
          simpa [Finset.mem_toLeft] using hx_u
        -- the fiber at Sum.inl a is f a
        have hg_f : g ∈ f a := by
          simpa using hg_match
        -- build membership in the left-hand biUnion
        apply Finset.mem_biUnion.mpr
        refine ⟨a, ha_toLeft, ?_⟩
        exact hg_f
    | inr b =>
        -- impossible case: the fiber is ∅
        have : False := by
          simpa using hg_match
        exact False.elim this