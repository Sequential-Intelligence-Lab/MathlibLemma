import Mathlib

lemma Fin.castIso_trans {l m n : ℕ} (h₁ : l = m) (h₂ : m = n) :
    (Fin.castIso h₁).trans (Fin.castIso h₂) = Fin.castIso (h₁.trans h₂) := by
  sorry
