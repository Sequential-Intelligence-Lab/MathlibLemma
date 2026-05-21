import Mathlib

-- 91. Existence of a canonical G-linear isomorphism between Ind and Coind modules.
lemma ind_coind_module_iso
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    ∃ φ : (Rep.ind S.subtype A) ≃ₗ[k] (Rep.coind S.subtype A),
      ∀ g : G, φ.toLinearMap ∘
        ((Rep.ind S.subtype A).ρ ⟨g, by simp⟩) =
          ((Rep.coind S.subtype A).ρ ⟨g, by simp⟩) ∘ φ.toLinearMap := by
  sorry
