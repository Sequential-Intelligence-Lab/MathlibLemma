import Mathlib

lemma fin_subtype_fintype_fixed_1 (n : ℕ) (p : Fin n → Prop) [DecidablePred p] :
    Nonempty (Fintype {i : Fin n // p i}) := by
  classical
  exact ⟨inferInstance⟩
