import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma ne_of_lt_of_le [Preorder α] {a b c : α}
    (h₁ : a < b) (h₂ : b ≤ c) (h₃ : c ≤ a) : b ≠ c := by
  -- From a < b and b ≤ c, get a < c
  have hac : a < c := lt_of_lt_of_le h₁ h₂
  -- From a < c and c ≤ a, get a < a, contradicting irreflexivity
  have haa : a < a := lt_of_lt_of_le hac h₃
  have hcontr : False := lt_irrefl _ haa
  intro _
  exact False.elim hcontr
