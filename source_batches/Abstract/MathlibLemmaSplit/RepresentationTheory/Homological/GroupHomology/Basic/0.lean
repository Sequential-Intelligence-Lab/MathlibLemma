import Mathlib

lemma Rep.Tor_obj_trivial_self (k G : Type*) [CommRing k] [Group G] (n : ℕ) :
    ((Rep.Tor k G n).obj (Rep.trivial k G k)).obj (Rep.trivial k G k) ≅
      (ModuleCat.of k (LinearMap.range (LinearMap.id : k →ₗ[k] k))) := by
  sorry
