import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_psigma_prop_left {α : Prop} {β : α → Type*}
    [Decidable α] [∀ a, Fintype (β a)] :
    Fintype.card (PSigma β) =
      if h : α then Fintype.card (β h) else 0 := by
  split_ifs with hα
  · -- Case: α is true
    have h_main : Fintype.card (PSigma β) = Fintype.card (β hα) := by
      classical
      -- Use the fact that α is a subsingleton to construct an equivalence
      have h₁ : Subsingleton α := by
        -- Prove that α is a subsingleton because it's a proposition
        exact inferInstance
      -- Construct the equivalence between PSigma β and β hα
      have h₂ : (PSigma β) ≃ (β hα) := by
        -- Use the fact that α is subsingleton to simplify the sigma type
        refine' {
          toFun := fun ⟨a, b⟩ => by
            -- Since α is subsingleton, a = hα
            have h₃ : a = hα := Subsingleton.elim a hα
            -- Substitute a with hα to get b : β hα
            subst h₃
            exact b
          invFun := fun b => ⟨hα, b⟩
          left_inv := by
            intro ⟨a, b⟩
            -- Show that the inverse of the forward function is the identity
            have h₃ : a = hα := Subsingleton.elim a hα
            subst h₃
            <;> simp
          right_inv := by
            intro b
            -- Show that the forward function of the inverse is the identity
            simp
        }
      -- Use the equivalence to show that the cardinalities are equal
      rw [Fintype.card_congr h₂]
    -- Substitute the result back into the goal
    rw [h_main]
  · -- Case: α is false
    have h_main : Fintype.card (PSigma β) = 0 := by
      classical
      -- Prove that PSigma β is empty when α is false
      have h₁ : IsEmpty (PSigma β) := by
        -- Show that there are no elements in PSigma β
        refine' ⟨fun ⟨a, _⟩ => _⟩
        -- Since α is false, a cannot exist
        have h₂ : ¬α := by simpa using hα
        exfalso
        exact h₂ a
      -- The cardinality of an empty type is 0
      rw [Fintype.card_eq_zero_iff]
      <;> simp_all [h₁]
    -- Substitute the result back into the goal
    rw [h_main]
    <;> simp_all