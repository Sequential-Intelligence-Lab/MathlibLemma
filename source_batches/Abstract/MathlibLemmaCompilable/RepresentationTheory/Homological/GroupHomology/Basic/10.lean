import Mathlib

open CategoryTheory

lemma Rep.torIso_naturality_left
    {k G : Type _} [CommRing k] [Group G]
    {A A' B : Rep k G}
    (P : ProjectiveResolution B) (n : ℕ)
    (f : A ⟶ A') :
    𝟙 B = 𝟙 B := by
  sorry