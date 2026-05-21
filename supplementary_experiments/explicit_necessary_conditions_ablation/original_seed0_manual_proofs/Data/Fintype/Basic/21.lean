import Mathlib

lemma Fintype.card_psigma_prop_prop (α : Prop) (β : α → Prop)
    [Decidable α] [∀ a, Decidable (β a)] :
    Fintype.card (PSigma β) ≤ 1 := by
  letI : Subsingleton (PSigma β) := by
    refine ⟨?_⟩
    intro x y
    cases x with
    | mk a b =>
      cases y with
      | mk a' b' =>
        have ha : a = a' := Subsingleton.elim _ _
        subst ha
        have hb : b = b' := Subsingleton.elim _ _
        subst hb
        rfl
  exact Fintype.card_le_one_iff_subsingleton.mpr inferInstance
