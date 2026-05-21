import Mathlib

lemma Rep.Tor_map_iso_left (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) {X X' : Rep k G} (e : X ≅ X') :
    (Rep.Tor k G n).map e.hom = (Rep.Tor k G n).map e.inv ≫
      (Rep.Tor k G n).map e.hom ≫
      (Rep.Tor k G n).map e.inv := by
  sorry
