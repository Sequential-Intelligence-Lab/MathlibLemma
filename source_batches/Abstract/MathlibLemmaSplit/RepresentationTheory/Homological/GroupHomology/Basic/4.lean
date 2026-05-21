import Mathlib

lemma Rep.Tor_map_iso_right (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) {Y Y' : Rep k G} (e : Y ≅ Y') :
    NatTrans.app ((Rep.Tor k G n).map (𝟙 X)) Y ≫
      ((Rep.Tor k G n).obj X).map e.hom =
      ((Rep.Tor k G n).obj X).map e.inv ≫
      ((Rep.Tor k G n).obj X).map e.hom ≫
      ((Rep.Tor k G n).obj X).map e.inv := by
  sorry
