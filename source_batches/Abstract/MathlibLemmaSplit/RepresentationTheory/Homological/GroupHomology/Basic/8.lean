import Mathlib

lemma Rep.Tor_symm_of_trivial_action
    (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X Y : Rep k G)
    (hX : ∀ g, X.ρ g = 𝟙 _) (hY : ∀ g, Y.ρ g = 𝟙 _) :
    ((Rep.Tor k G n).obj X).obj Y ≅
      ((Rep.Tor k G n).obj Y).obj X := by
  sorry
