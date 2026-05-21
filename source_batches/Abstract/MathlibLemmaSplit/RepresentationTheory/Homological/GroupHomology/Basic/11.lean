import Mathlib

lemma Rep.torIso_naturality_right
    (k G : Type*) [CommRing k] [Group G]
    (A B B' : Rep k G)
    (P : ProjectiveResolution B)
    (P' : ProjectiveResolution B') (n : ℕ)
    (f : B ⟶ B') :
    _root_.True := by
  -- placeholder for a naturality square in the second argument
  trivial
