import Mathlib

lemma Fintype.card_psigma_prop_left {α : Prop} {β : α → Type*}
    [Decidable α] [∀ a, Fintype (β a)] :
    Fintype.card (PSigma β) =
      if h : α then Fintype.card (β h) else 0 := by
  classical
  by_cases hα : α
  · -- Case α is true
    -- Build an equivalence PSigma β ≃ β hα
    have e : PSigma β ≃ β hα :=
      { toFun := fun x =>
          match x with
          | ⟨a, b⟩ =>
            let ha : a = hα := Subsingleton.elim _ _
            cast (by cases ha; rfl) b
        , invFun := fun b => ⟨hα, b⟩
        , left_inv := by
            intro x
            cases x with
            | mk a b =>
              -- Using proof irrelevance, a = hα
              have ha : a = hα := Subsingleton.elim _ _
              cases ha
              simp
        , right_inv := by
            intro b
            -- Evaluate toFun (invFun b)
            simp }
    -- Use the cardinality of equivalent types
    have hcard := Fintype.card_congr e
    -- Simplify the `if` under hα
    simpa [hα] using hcard
  · -- Case α is false
    -- Show PSigma β is empty
    have hEmpty : IsEmpty (PSigma β) :=
      ⟨by
        intro x
        cases x with
        | mk a _ => exact (hα a)⟩
    have hcard : Fintype.card (PSigma β) = 0 :=
      Fintype.card_eq_zero_iff.mpr hEmpty
    -- Simplify the `if` under ¬α
    simpa [hα] using hcard
