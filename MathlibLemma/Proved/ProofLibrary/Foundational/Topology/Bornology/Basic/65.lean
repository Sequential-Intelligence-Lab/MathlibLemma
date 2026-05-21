import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isCobounded_univ_iff [Bornology α] :
    IsCobounded (univ : Set α) ↔ True := by
  constructor
  · intro _
    exact True.intro
  · intro _
    -- `IsCobounded (univ : Set α)` simplifies to `IsBounded (univ : Set α)`
    -- which holds in any bornology.
    simpa [IsCobounded]
