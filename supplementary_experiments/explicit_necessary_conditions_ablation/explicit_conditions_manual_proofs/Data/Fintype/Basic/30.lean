import Mathlib

lemma fresh_fintype_sigma_of_fintype
    {α : Type*} [Fintype α] (β : α → Type*)
    [∀ a, Fintype (β a)] : Nonempty (Fintype (Sigma β)) := by
  classical
  exact ⟨inferInstance⟩
