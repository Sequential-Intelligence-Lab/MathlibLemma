import Mathlib

universe u

variable {k G : Type u}

/-! ## Lemmas about `GroupAlgebra.average` -/

section Average

variable [Field k] [Group G] [Fintype G] [Invertible (Fintype.card G : k)]

open MonoidAlgebra GroupAlgebra CategoryTheory

lemma Rep.invariantsFunctor_map_epi
    {X Y : Rep k G} (f : X ⟶ Y) [CategoryTheory.Epi f] :
    CategoryTheory.Epi ((Rep.invariantsFunctor k G).map f) := by
  classical
  -- In `ModuleCat`, epis are surjective linear maps.
  refine (ModuleCat.epi_iff_surjective _).2 ?_
  intro y
  have hf_surj : Function.Surjective f.hom :=
    (Rep.epi_iff_surjective f).1 (by infer_instance)
  rcases hf_surj y.1 with ⟨x0, hx0⟩
  refine ⟨⟨(X.ρ.averageMap) x0, X.ρ.averageMap_invariant x0⟩, ?_⟩
  refine Subtype.ext (by
    -- `invariantsFunctor.map f` is `f` on underlying vectors.
    -- So we reduce to an equality in `Y`.
    change f.hom ((X.ρ.averageMap) x0) = y.1
    -- `averageMap` commutes with morphisms of representations.
    have hcomm : f.hom ((X.ρ.averageMap) x0) = (Y.ρ.averageMap) (f.hom x0) := by
      -- Expand both `averageMap`s using the explicit formula for `GroupAlgebra.average`.
      simp [Representation.averageMap, GroupAlgebra.average, map_sum, hom_comm_apply,
        Finset.smul_sum]
    -- `averageMap` is the identity on invariants.
    calc
      f.hom ((X.ρ.averageMap) x0) = (Y.ρ.averageMap) (f.hom x0) := hcomm
      _ = (Y.ρ.averageMap) y.1 := by simp [hx0]
      _ = y.1 := (Y.ρ.averageMap_id y.1 y.2))


end Average
